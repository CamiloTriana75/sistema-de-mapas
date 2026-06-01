-- Replace the one-review-per-user rule with regular lookup indexes.
CREATE INDEX `resenas_lugarId_idx` ON `resenas`(`lugarId`);
CREATE INDEX `resenas_usuarioId_idx` ON `resenas`(`usuarioId`);
DROP INDEX `resenas_lugarId_usuarioId_key` ON `resenas`;
