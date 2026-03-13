create database if not exists gym_db;
use gym_db;


create table gym
(
    close_time time(6)      not null,
    open_time  time(6)      not null,
    id         bigint auto_increment
        primary key,
    address    varchar(255) not null
);


create table user
(
    id        bigint auto_increment
        primary key,
    password  varchar(255)           not null,
    user_name varchar(255)           not null,
    role      enum ('ADMIN', 'USER') not null
);


create table item
(
    price     int                                not null,
    stock     int                                not null,
    gym_id    bigint                             not null,
    id        bigint auto_increment primary key,
    item_kind enum ('CHIKEN__BREAST', 'PROTEIN') not null,
    constraint FKmou16nfmuefg3j32tjtprfe7s
        foreign key (gym_id) references gym (id) on delete cascade
);


create table trainer
(
    gym_id       bigint       not null,
    id           bigint auto_increment
        primary key,
    name         varchar(255) not null,
    introduction longtext     not null,
    constraint FKsm6m5426g7weh8dejbvi8xt2l
        foreign key (gym_id) references gym (id) on delete cascade
);


create table trainer_schedule
(
    end_time    time(6) not null,
    start_time  time(6) not null,
    id          bigint auto_increment primary key,
    trainer_id  bigint  not null,
    day_of_week enum ('FRIDAY', 'MONDAY', 'SATURDAY', 'SUNDAY', 'THURSDAY', 'TUESDAY', 'WEDNESDAY') null,
    constraint FK9dh3oglec4kvkfulgytcwuu5w foreign key (trainer_id) references trainer (id) on delete cascade
);


create table gym_review
(
    score   int          not null,
    gym_id  bigint       not null,
    id      bigint auto_increment
        primary key,
    user_id bigint       not null,
    content varchar(255) not null,
    constraint FK6j5fx4p1omdv2gesd73j1v3p4
        foreign key (user_id) references user (id) on delete cascade,
    constraint FKgdpp1y1vlwcvg6agb6upb43wl
        foreign key (gym_id) references gym (id) on delete cascade
);


create table trainer_review
(
    score      int          not null,
    id         bigint auto_increment
        primary key,
    trainer_id bigint       not null,
    user_id    bigint       not null,
    content    varchar(255) not null,
    constraint FK5bjqfe5ostl24mkwy26v139gl
        foreign key (user_id) references user (id) on delete cascade,
    constraint FKnavuy5yk0b2liboxt1i3nf9or
        foreign key (trainer_id) references trainer (id) on delete cascade
);


create table lesson_schedule
(
    date            date                                       not null,
    end_time        int                                        not null,
    start_time      int                                        not null,
    id              bigint auto_increment
        primary key,
    trainer_id      bigint                                     not null,
    user_id         bigint                                     not null,
    progress_status enum ('CANCELLED', 'COMPLETED', 'PENDING') not null,
    constraint FK5rtboo02an2c4ehm4860knc55
        foreign key (trainer_id) references trainer (id) on delete cascade,
    constraint FKoninp442nip48qqygsraqoien
        foreign key (user_id) references user (id) on delete cascade
);


create table orders
(
    total_price     int                                        not null,
    id              bigint auto_increment
        primary key,
    user_id         bigint                                     not null,
    progress_status enum ('CANCELLED', 'COMPLETED', 'PENDING') not null,
    constraint FKel9kyl84ego2otj2accfd8mr7
        foreign key (user_id) references user (id) on delete cascade
);


create table order_item
(
    total_price int    not null,
    id          bigint auto_increment
        primary key,
    item_id     bigint not null,
    order_id    bigint not null,
    constraint FKija6hjjiit8dprnmvtvgdp6ru
        foreign key (item_id) references item (id) on delete cascade,
    constraint FKt4dc2r9nbvbujrljv3e23iibt
        foreign key (order_id) references orders (id) on delete cascade
);