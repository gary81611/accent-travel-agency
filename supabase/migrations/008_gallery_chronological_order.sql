-- Put the public photo gallery in chronological order, newest first.
-- Dates are the capture date from EXIF when the original file still has it,
-- otherwise the month and year (or year only) in the caption.
-- Photos whose caption has a year but no month stay after the month-dated
-- photos from that same year. Same-date photos keep their previous relative order.
-- Only the gallery trip is updated. Trip photos are left alone.
-- Safe to re-run: each listed photo is set to an absolute display_order.

update public.photos as p
set display_order = v.display_order
from (
  values
  ('a1e5b990-9d6f-4155-9dfd-fa933042b448'::uuid, 0),
  ('ea896c83-825b-499d-a052-b336e1080c8a'::uuid, 1),
  ('aaa84c5f-953f-45cf-a086-bf83f6d5a8d2'::uuid, 2),
  ('f47eaeb6-e54b-4911-a272-5c77051d8646'::uuid, 3),
  ('9a176f12-6c48-4231-a116-af5f25939edb'::uuid, 4),
  ('c890cf58-00df-429e-b1d1-84eb155aad50'::uuid, 5),
  ('c2624fe1-3134-4e7e-9758-ad2d8b121b46'::uuid, 6),
  ('6c8275bc-de0a-464c-84f8-ad9e48cb5e68'::uuid, 7),
  ('197f016f-721b-4a10-930d-387fce177934'::uuid, 8),
  ('12dc2740-228f-4a26-ad5a-157a36a89178'::uuid, 9),
  ('103489fb-6d76-49fb-892d-3f77e3463ee0'::uuid, 10),
  ('4f64b43d-223d-42e7-9631-1972ae04d317'::uuid, 11),
  ('437b01dc-6d1b-43e4-a722-b76bb1cc29ea'::uuid, 12),
  ('d01c6b52-4830-4568-a33e-0e7b06e3280c'::uuid, 13),
  ('8ad3fa04-d3ae-486b-84db-06718e374be0'::uuid, 14),
  ('5df56ac5-f7cf-40f6-a23f-859292cab7f9'::uuid, 15),
  ('1d24d760-ed20-4148-962d-ca977f74577f'::uuid, 16),
  ('9d9b1fd1-7683-4aae-a075-c01df639466b'::uuid, 17),
  ('e5bf3c26-45ac-4074-a84f-d36f1bf5fb4c'::uuid, 18),
  ('ec868ac5-fcd4-4e6b-91bc-c7c008090939'::uuid, 19),
  ('376e8592-6480-400e-b8c8-4c78845d3b76'::uuid, 20),
  ('21a38cbf-1616-4e9d-862c-dd5c0c8cb4d7'::uuid, 21),
  ('46cd08b1-dc6c-404c-8b59-dd2cdbde164a'::uuid, 22),
  ('74131c2c-fd40-41ea-9cec-b4b6af7e6b2b'::uuid, 23),
  ('59c3b009-9b7b-4839-bc88-10356b99aa3c'::uuid, 24),
  ('e45021b2-dce5-4c6f-a541-903dc9d1d53c'::uuid, 25),
  ('6519acfb-485a-455d-a2d2-bcf54b158913'::uuid, 26),
  ('c28e7375-171a-4855-ab13-181f66afe71f'::uuid, 27),
  ('4b8d8e35-dde7-4987-a358-b08bc5f2cebe'::uuid, 28),
  ('cb08c71c-21ec-44b2-ba8d-bd59fec37b8c'::uuid, 29),
  ('76460e1f-72c9-4013-a07c-1ff9c6e6e596'::uuid, 30),
  ('1dfbb228-1768-49ef-bbf1-54d6d825cd21'::uuid, 31),
  ('e463cea7-b9c2-4236-a296-535bfda00612'::uuid, 32),
  ('2436e9f6-2a08-4bfe-b1f5-b17a557cfb38'::uuid, 33),
  ('1b5a293f-fd3b-4328-81c5-763b43329c07'::uuid, 34),
  ('d4be6ff3-dfc3-4de4-bd50-53392e68d014'::uuid, 35),
  ('7b47e266-b736-4d6b-8af2-bcdd60833c1a'::uuid, 36),
  ('da227c1b-a284-4b9d-9683-54b77f0440df'::uuid, 37),
  ('abc517d7-0861-4c1e-b8d6-c5f50de18ae5'::uuid, 38),
  ('2f1d4a9e-5465-4899-a2da-ac86e511ef2a'::uuid, 39),
  ('623d9049-286f-4020-9f41-01eaf56e3ad2'::uuid, 40),
  ('6e886eb7-6f95-4b31-a0ac-e5be03e1d9ef'::uuid, 41),
  ('9b1e42d8-ed6b-4076-ac15-392c41365da0'::uuid, 42),
  ('70ba7cd4-7d5f-4de7-a7ed-1337c88bee3d'::uuid, 43),
  ('7324de3e-e1e0-43e4-8ac7-b83ddb9cda2c'::uuid, 44),
  ('002e597d-9623-4780-98c5-65a0734a63db'::uuid, 45),
  ('033adc33-12ca-4294-a547-5664374f7a4e'::uuid, 46),
  ('da3d9f9c-31f1-4de3-886b-165889b48cb9'::uuid, 47),
  ('6e17b44e-c7d9-42ea-b955-6c887c846438'::uuid, 48),
  ('d671f8ff-cc6d-4a45-9822-6e8aac4640cd'::uuid, 49),
  ('8103b618-0ef3-4f36-8cb8-04cb91596b1f'::uuid, 50),
  ('26abcb8b-a335-485a-9463-09fd6b3c7f64'::uuid, 51),
  ('8b13ded7-83de-4e85-b19c-cf95c046121d'::uuid, 52)
) as v(id, display_order)
where p.id = v.id
  and p.trip_id = (select id from public.trips where slug = 'gallery');
