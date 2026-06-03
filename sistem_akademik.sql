/*
SQLyog Community v13.3.1 (64 bit)
MySQL - 10.4.32-MariaDB : Database - sistem_akademik
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`sistem_akademik` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `sistem_akademik`;

/*Table structure for table `dosen` */

DROP TABLE IF EXISTS `dosen`;

CREATE TABLE `dosen` (
  `nip` int(11) NOT NULL,
  `nama_dosen` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`nip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `dosen` */

insert  into `dosen`(`nip`,`nama_dosen`,`email`,`no_hp`) values 
(1,'Dr. Ahmad Rizki','ahmad@kampus.ac.id','081111111101'),
(2,'Dr. Siti Rahma','siti@kampus.ac.id','081111111102'),
(3,'Bambang Wijaya, M.Kom','bambang@kampus.ac.id','081111111103'),
(4,'Rina Kurniawati, M.T','rina@kampus.ac.id','081111111104'),
(5,'Dedi Prakoso, M.Kom','dedi@kampus.ac.id','081111111105'),
(6,'Agus Setiawan, M.Kom','agus@kampus.ac.id','081111111106'),
(7,'Lina Marlina, M.T','lina@kampus.ac.id','081111111107'),
(8,'Yusuf Hidayat, M.Kom','yusuf@kampus.ac.id','081111111108'),
(9,'Sari Wulandari, M.T','sari@kampus.ac.id','081111111109'),
(10,'Rudi Hartono, M.Kom','rudi@kampus.ac.id','081111111110');

/*Table structure for table `jurusan` */

DROP TABLE IF EXISTS `jurusan`;

CREATE TABLE `jurusan` (
  `id_jurusan` int(11) NOT NULL,
  `nama_jurusan` varchar(100) DEFAULT NULL,
  `fakultas` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_jurusan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `jurusan` */

insert  into `jurusan`(`id_jurusan`,`nama_jurusan`,`fakultas`) values 
(1,'Teknik Informatika','Fakultas Teknik'),
(2,'Sistem Informasi','Fakultas Teknik'),
(3,'Teknik Komputer','Fakultas Teknik'),
(4,'Data Science','Fakultas Sains'),
(5,'Manajemen Informatika','Fakultas Vokasi'),
(6,'Teknik Elektro','Fakultas Teknik'),
(7,'Teknik Industri','Fakultas Teknik'),
(8,'Bisnis Digital','Fakultas Ekonomi dan Bisnis'),
(9,'Akuntansi','Fakultas Ekonomi dan Bisnis'),
(10,'Sistem Komputer','Fakultas Teknik');

/*Table structure for table `kelas` */

DROP TABLE IF EXISTS `kelas`;

CREATE TABLE `kelas` (
  `id_kelas` int(11) NOT NULL,
  `nama_kelas` varchar(20) DEFAULT NULL,
  `id_mk` varchar(10) DEFAULT NULL,
  `nip` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_kelas`),
  KEY `id_mk` (`id_mk`),
  KEY `nip` (`nip`),
  CONSTRAINT `kelas_ibfk_1` FOREIGN KEY (`id_mk`) REFERENCES `matakuliah` (`id_mk`),
  CONSTRAINT `kelas_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `dosen` (`nip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `kelas` */

insert  into `kelas`(`id_kelas`,`nama_kelas`,`id_mk`,`nip`) values 
(1,'TI-1A','MK001',1),
(2,'SI-1A','MK002',2),
(3,'TK-1A','MK003',3),
(4,'DS-1A','MK004',4),
(5,'MI-1A','MK005',5),
(6,'TE-1A','MK006',6),
(7,'TI-IND-1A','MK007',7),
(8,'BD-1A','MK008',8),
(9,'AK-1A','MK009',9),
(10,'SK-1A','MK010',10);

/*Table structure for table `krs` */

DROP TABLE IF EXISTS `krs`;

CREATE TABLE `krs` (
  `id_krs` int(11) NOT NULL,
  `semester` int(11) DEFAULT NULL,
  `nim` int(11) DEFAULT NULL,
  `id_kelas` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_krs`),
  KEY `nim` (`nim`),
  KEY `id_kelas` (`id_kelas`),
  CONSTRAINT `krs_ibfk_1` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`),
  CONSTRAINT `krs_ibfk_2` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `krs` */

insert  into `krs`(`id_krs`,`semester`,`nim`,`id_kelas`) values 
(1,1,1001,1),
(2,1,1002,2),
(3,2,1003,3),
(4,2,1004,4),
(5,3,1005,5),
(6,3,1006,6),
(7,4,1007,7),
(8,4,1008,8),
(9,5,1009,9),
(10,5,1010,10);

/*Table structure for table `mahasiswa` */

DROP TABLE IF EXISTS `mahasiswa`;

CREATE TABLE `mahasiswa` (
  `nim` int(11) NOT NULL,
  `nama_mhs` varchar(100) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `alamat` varchar(250) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `angkatan` int(11) DEFAULT NULL,
  `id_jurusan` int(11) DEFAULT NULL,
  PRIMARY KEY (`nim`),
  KEY `id_jurusan` (`id_jurusan`),
  CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`id_jurusan`) REFERENCES `jurusan` (`id_jurusan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `mahasiswa` */

insert  into `mahasiswa`(`nim`,`nama_mhs`,`jenis_kelamin`,`alamat`,`no_hp`,`email`,`angkatan`,`id_jurusan`) values 
(1001,'Ahmad Fauzi','L','Bandung','081234560001','ahmad.fauzi@gmail.com',2023,1),
(1002,'Siti Nurhaliza','P','Jakarta','081234560002','siti.nurhaliza@gmail.com',2023,2),
(1003,'Budi Santoso','L','Surabaya','081234560003','budi.santoso@gmail.com',2022,3),
(1004,'Dewi Lestari','P','Yogyakarta','081234560004','dewi.lestari@gmail.com',2022,4),
(1005,'Eko Prasetyo','L','Semarang','081234560005','eko.prasetyo@gmail.com',2021,5),
(1006,'Fitri Handayani','P','Malang','081234560006','fitri.handayani@gmail.com',2023,6),
(1007,'Gilang Ramadhan','L','Bogor','081234560007','gilang.ramadhan@gmail.com',2021,7),
(1008,'Hana Putri','P','Depok','081234560008','hana.putri@gmail.com',2022,8),
(1009,'Iqbal Maulana','L','Bekasi','081234560009','iqbal.maulana@gmail.com',2023,9),
(1010,'Jihan Safitri','P','Tangerang','081234560010','jihan.safitri@gmail.com',2021,10);

/*Table structure for table `matakuliah` */

DROP TABLE IF EXISTS `matakuliah`;

CREATE TABLE `matakuliah` (
  `id_mk` varchar(10) NOT NULL,
  `nama_mk` varchar(100) DEFAULT NULL,
  `sks` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_mk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `matakuliah` */

insert  into `matakuliah`(`id_mk`,`nama_mk`,`sks`) values 
('MK001','Basis Data',3),
('MK002','Pemrograman Web',3),
('MK003','Algoritma dan Struktur Data',4),
('MK004','Jaringan Komputer',3),
('MK005','Sistem Operasi',3),
('MK006','Pemrograman Mobile',3),
('MK007','Kecerdasan Buatan',3),
('MK008','Data Mining',3),
('MK009','Cloud Computing',3),
('MK010','Keamanan Siber',3);

/*Table structure for table `nilai` */

DROP TABLE IF EXISTS `nilai`;

CREATE TABLE `nilai` (
  `id_nilai` int(11) NOT NULL,
  `tugas` decimal(5,2) DEFAULT NULL,
  `uts` decimal(5,2) DEFAULT NULL,
  `uas` decimal(5,2) DEFAULT NULL,
  `nilai_akhir` decimal(5,2) DEFAULT NULL,
  `nim` int(11) DEFAULT NULL,
  `id_kelas` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_nilai`),
  KEY `nim` (`nim`),
  KEY `id_kelas` (`id_kelas`),
  CONSTRAINT `nilai_ibfk_1` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`),
  CONSTRAINT `nilai_ibfk_2` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `nilai` */

insert  into `nilai`(`id_nilai`,`tugas`,`uts`,`uas`,`nilai_akhir`,`nim`,`id_kelas`) values 
(1,85.00,80.00,90.00,85.00,1001,1),
(2,78.00,75.00,80.00,77.00,1002,2),
(3,88.00,90.00,87.00,88.00,1003,3),
(4,70.00,72.00,75.00,72.00,1004,4),
(5,60.00,65.00,68.00,64.00,1005,5),
(6,90.00,92.00,95.00,92.00,1006,6),
(7,76.00,78.00,80.00,78.00,1007,7),
(8,82.00,84.00,86.00,84.00,1008,8),
(9,67.00,69.00,70.00,68.00,1009,9),
(10,88.00,85.00,90.00,87.00,1010,10);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
