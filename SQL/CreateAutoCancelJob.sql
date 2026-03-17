-- Script to create Auto Cancellation Procedure and Scheduler Job

-- 1. Create the stored procedure
CREATE OR REPLACE PROCEDURE auto_cancel_tickets AS
BEGIN
  -- Insert into CANCEL_LOG_3
  INSERT INTO CANCEL_LOG_3 (CANCELLATION_ID, TICKET_ID, CANCELLATION_TYPE, CANCELLATION_DATE, CANCELLATION_REASON)
  SELECT 
    seq_cancel_id.NEXTVAL,
    t.TICKET_ID,
    'Auto Cancel',
    SYSDATE,
    'Unpaid within 1 hour of showtime'
  FROM TICKET_3 t
  JOIN SHOW_3 s ON t.SHOW_ID = s.SHOW_ID
  JOIN TIME_SLOT_3 ts ON s.TIME_SLOT_ID = ts.TIME_SLOT_ID
  WHERE t.PAYMENT_STATUS = 'BOOKED'
  AND CAST(s.SHOW_DATE AS TIMESTAMP) + (ts.START_TIME - TRUNC(ts.START_TIME)) <= SYSDATE + (1/24);

  -- Update TICKET_3 status
  UPDATE TICKET_3 t
  SET PAYMENT_STATUS = 'CANCELLED'
  WHERE t.PAYMENT_STATUS = 'BOOKED'
  AND EXISTS (
      SELECT 1 FROM SHOW_3 s 
      JOIN TIME_SLOT_3 ts ON s.TIME_SLOT_ID = ts.TIME_SLOT_ID
      WHERE s.SHOW_ID = t.SHOW_ID
      AND CAST(s.SHOW_DATE AS TIMESTAMP) + (ts.START_TIME - TRUNC(ts.START_TIME)) <= SYSDATE + (1/24)
  );

  COMMIT;
END;
/

-- 2. Drop existing job if it exists (to avoid errors)
BEGIN
  DBMS_SCHEDULER.DROP_JOB (job_name => 'AUTO_CANCEL_TICKETS_JOB');
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -27443 THEN RAISE; END IF;
END;
/

-- 3. Create the scheduler job
BEGIN
  DBMS_SCHEDULER.CREATE_JOB (
    job_name        => 'AUTO_CANCEL_TICKETS_JOB',
    job_type        => 'PLSQL_BLOCK',
    job_action      => 'BEGIN auto_cancel_tickets; END;',
    start_date      => SYSTIMESTAMP,
    repeat_interval => 'FREQ=MINUTELY; INTERVAL=5',
    enabled         => TRUE,
    comments        => 'Job to run auto cancellation for unpaid tickets 1 hr before showtime'
  );
END;
/

EXIT;
