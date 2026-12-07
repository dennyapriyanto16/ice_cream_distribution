USE ice_distribution;

ALTER TABLE freezers
  ADD COLUMN maintenance_setting_id TINYINT NOT NULL DEFAULT 1 AFTER outlet_id,
  ADD KEY idx_freezers_maintenance_setting (maintenance_setting_id),
  ADD CONSTRAINT fk_freezers_maintenance_setting
    FOREIGN KEY (maintenance_setting_id)
    REFERENCES maintenance_settings (setting_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT;
