CREATE TABLE IF NOT EXISTS `__EFMigrationsHistory` (
    `MigrationId` varchar(150) CHARACTER SET utf8mb4 NOT NULL,
    `ProductVersion` varchar(32) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK___EFMigrationsHistory` PRIMARY KEY (`MigrationId`)
) CHARACTER SET=utf8mb4;

START TRANSACTION;

ALTER DATABASE CHARACTER SET utf8mb4;

CREATE TABLE `AspNetRoles` (
    `Id` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `Name` varchar(256) CHARACTER SET utf8mb4 NULL,
    `NormalizedName` varchar(256) CHARACTER SET utf8mb4 NULL,
    `ConcurrencyStamp` longtext CHARACTER SET utf8mb4 NULL,
    CONSTRAINT `PK_AspNetRoles` PRIMARY KEY (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `AspNetUsers` (
    `Id` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `Registration` datetime(6) NOT NULL,
    `LastLogin` datetime(6) NOT NULL,
    `FullName` varchar(100) CHARACTER SET utf8mb4 NULL,
    `BirthDay` datetime(6) NULL,
    `Disabled` tinyint(1) NOT NULL,
    `ImageTitle` longtext CHARACTER SET utf8mb4 NULL,
    `ImageData` longblob NULL,
    `ParentId` varchar(255) CHARACTER SET utf8mb4 NULL,
    `UserName` varchar(256) CHARACTER SET utf8mb4 NULL,
    `NormalizedUserName` varchar(256) CHARACTER SET utf8mb4 NULL,
    `Email` varchar(256) CHARACTER SET utf8mb4 NULL,
    `NormalizedEmail` varchar(256) CHARACTER SET utf8mb4 NULL,
    `EmailConfirmed` tinyint(1) NOT NULL,
    `PasswordHash` longtext CHARACTER SET utf8mb4 NULL,
    `SecurityStamp` longtext CHARACTER SET utf8mb4 NULL,
    `ConcurrencyStamp` longtext CHARACTER SET utf8mb4 NULL,
    `PhoneNumber` longtext CHARACTER SET utf8mb4 NULL,
    `PhoneNumberConfirmed` tinyint(1) NOT NULL,
    `TwoFactorEnabled` tinyint(1) NOT NULL,
    `LockoutEnd` datetime(6) NULL,
    `LockoutEnabled` tinyint(1) NOT NULL,
    `AccessFailedCount` int NOT NULL,
    CONSTRAINT `PK_AspNetUsers` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_AspNetUsers_AspNetUsers_ParentId` FOREIGN KEY (`ParentId`) REFERENCES `AspNetUsers` (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `FileTypes` (
    `Id` int NOT NULL AUTO_INCREMENT,
    `Title` longtext CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_FileTypes` PRIMARY KEY (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `MemoryCategories` (
    `Id` int NOT NULL AUTO_INCREMENT,
    `Name` varchar(30) CHARACTER SET utf8mb4 NOT NULL,
    `Order` int NOT NULL,
    CONSTRAINT `PK_MemoryCategories` PRIMARY KEY (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `Subscriptions` (
    `Id` bigint NOT NULL AUTO_INCREMENT,
    `MaxMemoryFileContent` int NOT NULL,
    `Cost` decimal(65,30) NOT NULL,
    `Name` longtext CHARACTER SET utf8mb4 NOT NULL,
    `IsFree` tinyint(1) NOT NULL,
    CONSTRAINT `PK_Subscriptions` PRIMARY KEY (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `AspNetRoleClaims` (
    `Id` int NOT NULL AUTO_INCREMENT,
    `RoleId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `ClaimType` longtext CHARACTER SET utf8mb4 NULL,
    `ClaimValue` longtext CHARACTER SET utf8mb4 NULL,
    CONSTRAINT `PK_AspNetRoleClaims` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_AspNetRoleClaims_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `AspNetRoles` (`Id`) ON DELETE CASCADE
) CHARACTER SET=utf8mb4;

CREATE TABLE `AspNetUserClaims` (
    `Id` int NOT NULL AUTO_INCREMENT,
    `UserId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `ClaimType` longtext CHARACTER SET utf8mb4 NULL,
    `ClaimValue` longtext CHARACTER SET utf8mb4 NULL,
    CONSTRAINT `PK_AspNetUserClaims` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_AspNetUserClaims_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE
) CHARACTER SET=utf8mb4;

CREATE TABLE `AspNetUserLogins` (
    `LoginProvider` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `ProviderKey` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `ProviderDisplayName` longtext CHARACTER SET utf8mb4 NULL,
    `UserId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_AspNetUserLogins` PRIMARY KEY (`LoginProvider`, `ProviderKey`),
    CONSTRAINT `FK_AspNetUserLogins_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE
) CHARACTER SET=utf8mb4;

CREATE TABLE `AspNetUserRoles` (
    `UserId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `RoleId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_AspNetUserRoles` PRIMARY KEY (`UserId`, `RoleId`),
    CONSTRAINT `FK_AspNetUserRoles_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `AspNetRoles` (`Id`) ON DELETE CASCADE,
    CONSTRAINT `FK_AspNetUserRoles_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE
) CHARACTER SET=utf8mb4;

CREATE TABLE `AspNetUserTokens` (
    `UserId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `LoginProvider` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `Name` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `Value` longtext CHARACTER SET utf8mb4 NULL,
    CONSTRAINT `PK_AspNetUserTokens` PRIMARY KEY (`UserId`, `LoginProvider`, `Name`),
    CONSTRAINT `FK_AspNetUserTokens_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE
) CHARACTER SET=utf8mb4;

CREATE TABLE `MemoryShareFlows` (
    `Id` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `SenderId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `ReceiverId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `SentData` datetime(6) NOT NULL,
    `Answered` datetime(6) NULL,
    `Answer` tinyint(1) NULL,
    CONSTRAINT `PK_MemoryShareFlows` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_MemoryShareFlows_AspNetUsers_ReceiverId` FOREIGN KEY (`ReceiverId`) REFERENCES `AspNetUsers` (`Id`),
    CONSTRAINT `FK_MemoryShareFlows_AspNetUsers_SenderId` FOREIGN KEY (`SenderId`) REFERENCES `AspNetUsers` (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `RefreshTokens` (
    `Id` int NOT NULL AUTO_INCREMENT,
    `Token` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `Expires` datetime(6) NOT NULL,
    `Created` datetime(6) NOT NULL,
    `Revoked` datetime(6) NULL,
    `UserId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `ClientId` longtext CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_RefreshTokens` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_RefreshTokens_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `EnabledExtensions` (
    `Id` int NOT NULL AUTO_INCREMENT,
    `MimeType` longtext CHARACTER SET utf8mb4 NOT NULL,
    `FileTypeId` int NOT NULL,
    CONSTRAINT `PK_EnabledExtensions` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_EnabledExtensions_FileTypes_FileTypeId` FOREIGN KEY (`FileTypeId`) REFERENCES `FileTypes` (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `Files` (
    `Id` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `CreatorId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `TypeId` int NOT NULL,
    `Creation` datetime(6) NOT NULL,
    `FileStoreId` longtext CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_Files` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_Files_AspNetUsers_CreatorId` FOREIGN KEY (`CreatorId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE RESTRICT,
    CONSTRAINT `FK_Files_FileTypes_TypeId` FOREIGN KEY (`TypeId`) REFERENCES `FileTypes` (`Id`) ON DELETE RESTRICT
) CHARACTER SET=utf8mb4;

CREATE TABLE `Memories` (
    `Id` bigint NOT NULL AUTO_INCREMENT,
    `Title` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
    `OwnerId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `CategoryId` int NOT NULL,
    `DateTime` datetime(6) NOT NULL,
    `Place` longtext CHARACTER SET utf8mb4 NULL,
    `MusicLink` longtext CHARACTER SET utf8mb4 NULL,
    `Tags` longtext CHARACTER SET utf8mb4 NULL,
    `Emotions` longtext CHARACTER SET utf8mb4 NULL,
    `Description` varchar(400) CHARACTER SET utf8mb4 NULL,
    CONSTRAINT `PK_Memories` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_Memories_AspNetUsers_OwnerId` FOREIGN KEY (`OwnerId`) REFERENCES `AspNetUsers` (`Id`),
    CONSTRAINT `FK_Memories_MemoryCategories_CategoryId` FOREIGN KEY (`CategoryId`) REFERENCES `MemoryCategories` (`Id`) ON DELETE RESTRICT
) CHARACTER SET=utf8mb4;

CREATE TABLE `UserSubscriptions` (
    `SubscriptionId` bigint NOT NULL,
    `UserId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_UserSubscriptions` PRIMARY KEY (`UserId`, `SubscriptionId`),
    CONSTRAINT `FK_UserSubscriptions_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`),
    CONSTRAINT `FK_UserSubscriptions_Subscriptions_SubscriptionId` FOREIGN KEY (`SubscriptionId`) REFERENCES `Subscriptions` (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `MemoryFiles` (
    `MemoryId` bigint NOT NULL,
    `FileId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    `IsNarration` tinyint(1) NOT NULL,
    `IsMain` tinyint(1) NOT NULL,
    CONSTRAINT `PK_MemoryFiles` PRIMARY KEY (`FileId`, `MemoryId`),
    CONSTRAINT `FK_MemoryFiles_Files_FileId` FOREIGN KEY (`FileId`) REFERENCES `Files` (`Id`),
    CONSTRAINT `FK_MemoryFiles_Memories_MemoryId` FOREIGN KEY (`MemoryId`) REFERENCES `Memories` (`Id`)
) CHARACTER SET=utf8mb4;

CREATE TABLE `MemoryPeople` (
    `MemoryId` bigint NOT NULL,
    `UserId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_MemoryPeople` PRIMARY KEY (`UserId`, `MemoryId`),
    CONSTRAINT `FK_MemoryPeople_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`),
    CONSTRAINT `FK_MemoryPeople_Memories_MemoryId` FOREIGN KEY (`MemoryId`) REFERENCES `Memories` (`Id`)
) CHARACTER SET=utf8mb4;

INSERT INTO `FileTypes` (`Id`, `Title`)
VALUES (1, 'Picture');

INSERT INTO `MemoryCategories` (`Id`, `Name`, `Order`)
VALUES (1, 'Family', 1);
INSERT INTO `MemoryCategories` (`Id`, `Name`, `Order`)
VALUES (2, 'Carrier', 2);
INSERT INTO `MemoryCategories` (`Id`, `Name`, `Order`)
VALUES (3, 'Studies', 3);
INSERT INTO `MemoryCategories` (`Id`, `Name`, `Order`)
VALUES (4, 'Hobbies', 4);
INSERT INTO `MemoryCategories` (`Id`, `Name`, `Order`)
VALUES (5, 'Friends', 5);

INSERT INTO `EnabledExtensions` (`Id`, `FileTypeId`, `MimeType`)
VALUES (1, 1, 'image/png');

INSERT INTO `EnabledExtensions` (`Id`, `FileTypeId`, `MimeType`)
VALUES (2, 1, 'image/jpeg');

INSERT INTO `EnabledExtensions` (`Id`, `FileTypeId`, `MimeType`)
VALUES (3, 1, 'image/gif');

CREATE INDEX `IX_AspNetRoleClaims_RoleId` ON `AspNetRoleClaims` (`RoleId`);

CREATE UNIQUE INDEX `RoleNameIndex` ON `AspNetRoles` (`NormalizedName`);

CREATE INDEX `IX_AspNetUserClaims_UserId` ON `AspNetUserClaims` (`UserId`);

CREATE INDEX `IX_AspNetUserLogins_UserId` ON `AspNetUserLogins` (`UserId`);

CREATE INDEX `IX_AspNetUserRoles_RoleId` ON `AspNetUserRoles` (`RoleId`);

CREATE INDEX `EmailIndex` ON `AspNetUsers` (`NormalizedEmail`);

CREATE UNIQUE INDEX `IX_AspNetUsers_Email` ON `AspNetUsers` (`Email`);

CREATE INDEX `IX_AspNetUsers_ParentId` ON `AspNetUsers` (`ParentId`);

CREATE UNIQUE INDEX `IX_AspNetUsers_UserName` ON `AspNetUsers` (`UserName`);

CREATE UNIQUE INDEX `UserNameIndex` ON `AspNetUsers` (`NormalizedUserName`);

CREATE INDEX `IX_EnabledExtensions_FileTypeId` ON `EnabledExtensions` (`FileTypeId`);

CREATE INDEX `IX_Files_CreatorId` ON `Files` (`CreatorId`);

CREATE INDEX `IX_Files_TypeId` ON `Files` (`TypeId`);

CREATE INDEX `IX_Memories_CategoryId` ON `Memories` (`CategoryId`);

CREATE INDEX `IX_Memories_OwnerId` ON `Memories` (`OwnerId`);

CREATE INDEX `IX_MemoryFiles_MemoryId` ON `MemoryFiles` (`MemoryId`);

CREATE INDEX `IX_MemoryPeople_MemoryId` ON `MemoryPeople` (`MemoryId`);

CREATE INDEX `IX_MemoryShareFlows_ReceiverId` ON `MemoryShareFlows` (`ReceiverId`);

CREATE INDEX `IX_MemoryShareFlows_SenderId` ON `MemoryShareFlows` (`SenderId`);

CREATE UNIQUE INDEX `IX_RefreshTokens_Token` ON `RefreshTokens` (`Token`);

CREATE INDEX `IX_RefreshTokens_UserId` ON `RefreshTokens` (`UserId`);

CREATE INDEX `IX_UserSubscriptions_SubscriptionId` ON `UserSubscriptions` (`SubscriptionId`);

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220602202130_Init', '6.0.9');

COMMIT;

START TRANSACTION;

ALTER TABLE `Memories` ADD `FilmOrder` int NULL;

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220618093930_Film', '6.0.9');

COMMIT;

START TRANSACTION;

ALTER TABLE `AspNetUsers` MODIFY COLUMN `BirthDay` datetime(6) NOT NULL DEFAULT '0001-01-01 00:00:00';

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220618131830_RequiredBirthday', '6.0.9');

COMMIT;

START TRANSACTION;

UPDATE `AspNetUsers` SET `FullName` = ''
WHERE `FullName` IS NULL;
SELECT ROW_COUNT();


ALTER TABLE `AspNetUsers` MODIFY COLUMN `FullName` varchar(100) CHARACTER SET utf8mb4 NOT NULL;

CREATE TABLE `Films` (
    `Id` bigint NOT NULL AUTO_INCREMENT,
    `Creation` datetime(6) NOT NULL,
    `FileStoreId` longtext CHARACTER SET utf8mb4 NOT NULL,
    `UserId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_Films` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_Films_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`)
) CHARACTER SET=utf8mb4;

UPDATE `FileTypes` SET `Title` = 'Image'
WHERE `Id` = 1;
SELECT ROW_COUNT();


INSERT INTO `FileTypes` (`Id`, `Title`)
VALUES (2, 'Video');

INSERT INTO `EnabledExtensions` (`Id`, `FileTypeId`, `MimeType`)
VALUES (4, 2, 'video/mp4');

CREATE UNIQUE INDEX `IX_Films_UserId` ON `Films` (`UserId`);

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220701155016_FilmUpdate', '6.0.9');

COMMIT;

START TRANSACTION;

ALTER TABLE `AspNetUsers` ADD `HasActualFilm` tinyint(1) NOT NULL DEFAULT FALSE;

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220701193507_UserActualFilm', '6.0.9');

COMMIT;

START TRANSACTION;

ALTER TABLE `AspNetUsers` DROP FOREIGN KEY `FK_AspNetUsers_AspNetUsers_ParentId`;

ALTER TABLE `EnabledExtensions` DROP FOREIGN KEY `FK_EnabledExtensions_FileTypes_FileTypeId`;

ALTER TABLE `Films` DROP FOREIGN KEY `FK_Films_AspNetUsers_UserId`;

ALTER TABLE `Memories` DROP FOREIGN KEY `FK_Memories_AspNetUsers_OwnerId`;

ALTER TABLE `MemoryFiles` DROP FOREIGN KEY `FK_MemoryFiles_Files_FileId`;

ALTER TABLE `MemoryFiles` DROP FOREIGN KEY `FK_MemoryFiles_Memories_MemoryId`;

ALTER TABLE `RefreshTokens` DROP FOREIGN KEY `FK_RefreshTokens_AspNetUsers_UserId`;

DROP TABLE `MemoryPeople`;

DROP TABLE `MemoryShareFlows`;

DROP TABLE `UserSubscriptions`;

DROP TABLE `Subscriptions`;

ALTER TABLE `Memories` RENAME COLUMN `OwnerId` TO `CreatorId`;

ALTER TABLE `Memories` DROP INDEX `IX_Memories_OwnerId`;

CREATE INDEX `IX_Memories_CreatorId` ON `Memories` (`CreatorId`);

ALTER TABLE `Memories` ADD `TimelineId` int NOT NULL DEFAULT 0;

CREATE TABLE `Timelines` (
    `Id` int NOT NULL AUTO_INCREMENT,
    `Creation` datetime(6) NOT NULL,
    `Private` tinyint(1) NOT NULL,
    `CreatorId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_Timelines` PRIMARY KEY (`Id`),
    CONSTRAINT `FK_Timelines_AspNetUsers_CreatorId` FOREIGN KEY (`CreatorId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE
) CHARACTER SET=utf8mb4;

CREATE TABLE `UserTimelines` (
    `TimelineId` int NOT NULL,
    `UserId` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK_UserTimelines` PRIMARY KEY (`UserId`, `TimelineId`),
    CONSTRAINT `FK_UserTimelines_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE,
    CONSTRAINT `FK_UserTimelines_Timelines_TimelineId` FOREIGN KEY (`TimelineId`) REFERENCES `Timelines` (`Id`) ON DELETE CASCADE
) CHARACTER SET=utf8mb4;

CREATE INDEX `IX_Memories_TimelineId` ON `Memories` (`TimelineId`);

CREATE INDEX `IX_Timelines_CreatorId` ON `Timelines` (`CreatorId`);

CREATE INDEX `IX_UserTimelines_TimelineId` ON `UserTimelines` (`TimelineId`);

ALTER TABLE `AspNetUsers` ADD CONSTRAINT `FK_AspNetUsers_AspNetUsers_ParentId` FOREIGN KEY (`ParentId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE;

ALTER TABLE `EnabledExtensions` ADD CONSTRAINT `FK_EnabledExtensions_FileTypes_FileTypeId` FOREIGN KEY (`FileTypeId`) REFERENCES `FileTypes` (`Id`) ON DELETE CASCADE;

ALTER TABLE `Films` ADD CONSTRAINT `FK_Films_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE;

ALTER TABLE `Memories` ADD CONSTRAINT `FK_Memories_AspNetUsers_CreatorId` FOREIGN KEY (`CreatorId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE;

ALTER TABLE `Memories` ADD CONSTRAINT `FK_Memories_Timelines_TimelineId` FOREIGN KEY (`TimelineId`) REFERENCES `Timelines` (`Id`) ON DELETE CASCADE;

ALTER TABLE `MemoryFiles` ADD CONSTRAINT `FK_MemoryFiles_Files_FileId` FOREIGN KEY (`FileId`) REFERENCES `Files` (`Id`) ON DELETE CASCADE;

ALTER TABLE `MemoryFiles` ADD CONSTRAINT `FK_MemoryFiles_Memories_MemoryId` FOREIGN KEY (`MemoryId`) REFERENCES `Memories` (`Id`) ON DELETE CASCADE;

ALTER TABLE `RefreshTokens` ADD CONSTRAINT `FK_RefreshTokens_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AspNetUsers` (`Id`) ON DELETE CASCADE;

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220916122123_AddTimelines', '6.0.9');

COMMIT;

START TRANSACTION;

ALTER TABLE `MemoryFiles` DROP COLUMN `IsMain`;

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220918133907_RemoveMemoryMainFlag', '6.0.9');

COMMIT;

START TRANSACTION;

ALTER TABLE `Memories` ADD `Type` int NOT NULL DEFAULT 0;

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220919192814_AddMemoryTypes', '6.0.9');

COMMIT;

START TRANSACTION;

ALTER TABLE `Timelines` DROP COLUMN `Private`;

ALTER TABLE `Timelines` ADD `Category` int NOT NULL DEFAULT 0;

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220921181337_AddTimelineCategory', '6.0.9');

COMMIT;

START TRANSACTION;

ALTER TABLE `Timelines` ADD `Title` longtext CHARACTER SET utf8mb4 NOT NULL;

INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
VALUES ('20220921182810_AddTimelineTitle', '6.0.9');

COMMIT;

