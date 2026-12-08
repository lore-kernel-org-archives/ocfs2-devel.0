Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713160;
	b=16tqXnX9gdQVzPMBnFJwt5p5W52poWiTsEpTS4UsSq1Ax8uXQXi9U7IXY/1Dtt/tP423
	 k2HVZ7WSj292Ziy26JNwydorCPZ7bSJ6KVqv5bdd7U12fsJHlUPhUlO2mzihntMSLdoW2
	 hcj+PPqr6/9gn4EOMaM9GB9H3M5eiGFKthPTqMovnRInEBSjisHNnIoPXA0RhMSm6V1Kx
	 ZAoqauYZ8YCJdDkK8ACRmCUhy9ZGXyXG1dw7mAWUde+rUM1pFpc3VG8WlQKzHO7JdXmbJ
	 LuQ6L5C2IdXrJBfNPTvJI/Solj9ntAON3/2EGMo/c/tMQgt31l+tHgvgU0oXnyHwGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713160;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HkQ8U1dUTkVjXP0dPMYMeKFWUGGdcDf38nWg024ZQxs=;
	b=sqzKnYEpyBmDHlzXKo2ih4z/cEBs5sqpti9psIGbwsBFACIiEOl7RAf+X/4CVVykc24z
	 H9fhyqKNhH/YbDGiLidnIRvNzJPD3dgnOWj1PybJojTUz2vO7gHcjO8RcMaIIog8pQkc5
	 BM0i1ML5pv/Vdc+niDX+NTk7Wzj7In1wxvGBvdzMjr2GhPhKlF8RxaqhXW1hu07HemOs3
	 NSIAU7NIU6/3JZMTus41m30W8d4dgJtCwDi23xuy05D0KnifFBU8e8+tRxBEq2c8UhSnP
	 bgHCg/Pqr1NC0XSCIY2cBBktEoLeXLOyl3rOLd5gQaGwVprPMSu0wqm+vmwGAbdaw2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=iewawPyM;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=OMCIEiND;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A50606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 06:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=iewawPyM;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=OMCIEiND
DKIM2-Signature: i=1; m=1; t=1796713160; d=talkjune.com; mf=PGIxYXVqM2xi
	cHdqcDd3ZWNlZW5ydmt1aXFhM2ZieWFpYXJ2eDZvYzIyb3I2emNyYzR0dnFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PG9jZnMyLWRldmVsQGxpc3RzLmxpbnV4LmRldj4=; s=
	cf-bounce:rsa-sha256:dgPCPkjcl54GCxOBOm8EhehVuQGreSMj7H6UyYexwOKOdGv5Q0PR
	H9P/xgBClDbWT2ktRh8KkJsuZYV86P74F3NXike8PkPThLHGSEM9HtL3FNA9kuLYrteQxi15
	44OQV7U7y+0BBOJfN3ZfaZ1MlM+68krQBSJK4NJ14SwDpGHIuSykg/zNtowj3qmp96Cxy4ch
	5gGdh+T2eAjHGcMyNc3eXVtlSS61emvG95O2jbnicb49rTmtJJ4PPQLCcqvpkaXB/xTEA2OF
	yM8I4Hdbd63SWeb+AtebuX7/KyON5gl7559pIaEAugQlJb4hXuCQpsDwFF2O9v8FtP3ZIa8I
	1Q==;
Message-Instance: m=1; h=sha256:UIdXqwJs6r2sMXYC39TH73z/MOshJHYLpDOKnJCY
	UzU=:6x5JiWfDRImL37bo5oNnK2KQ/vdWZ21knDOPnW6d0Kc=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796713160; x=1797317960; bh=
	HkQ8U1dUTkVjXP0dPMYMeKFWUGGdcDf38nWg024ZQxs=; b=iewawPyM4DKq6nmoSSokjS9GyrJ
	kRImTPrK8bMUlqdG7bTr1j+NlqZOoCrEV3Qf4ipyxw1d7Q6ALiZVlcpFZlOoEK1tYqmuyDtP0OY
	cCggbbNZKupaaQ/pXkUUfxyQ2o1Z8pbjvCKI/nBxboQnuVepr5ZI0eOjpFlrexKM+h4McOF72oR
	wsrkI6vtV6uz4y7BVgMS+RzMuftsu1O7FN+j2CiOETHUna6vkA+YBOStoOTjurneKgdeFGBsogP
	630WzX57PtNxbJY40aomedRvUIObBzHVI4GDHJR+cCYTW/DSGRv8E84V1Fvykx9rX1/uI2FCJvK
	GETfag4356C2DaA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796713160; x=1797317960; bh=
	HkQ8U1dUTkVjXP0dPMYMeKFWUGGdcDf38nWg024ZQxs=; b=OMCIEiNDWkPFpdHHkTQrw5cigBB
	co9lBExR+qzAR5QNv2umFapa7aJgJlx+VMCXIKSzS2JdrXU0tlHnWPAPT6Egllng/+DdVgXWp17
	64XwQkSkMlGvjY3Su3IdWiB0oCnObyB5UBy26zg215/QtHHCMyv2SWp1yE1ML8X3GuV8bpqHl+x
	/o/nhtBbyoBVklxzfPLGaZCsJ6pkZUSPQtBAiwWW6sa02aI3l+AQxQcoucOtROnKF2+AySutXll
	QuPpAJ7Rh1LbJlQHO8dBEqmj1/+byW1Z9lBuQ+B/khPx2ePuGfdo1RhDJRqk4hJDG2APOATmgx5
	TWSf1ZayD7PQACw==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <IR3ZggtWOr8G4vzstbwRnCZPmgvXnk8y9xe9@talkjune.com>
Date: Tue, 08 Dec 2026 06:59:11 +0000
Subject: [PATCH] ocfs2: validate the extent list of a refcount tree root
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Heming Zhao" <heming.zhao@suse.com>, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org, "Jiasheng
 Jiang" <jiashengjiangcool@gmail.com>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

ocfs2_validate_refcount_block() checks rf_records of a refcount leaf
but skips a tree root (OCFS2_REFCOUNT_TREE_FL), on the grounds that its
rf_list is checked by ocfs2_validate_extent_block().  It is not: that
validator only runs on the extent blocks below the root, so l_count and
l_next_free_rec of the root list are used as read from disk.

ocfs2_get_refcount_rec() walks rf_list.l_recs[] down from
l_next_free_rec - 1 and __ocfs2_find_path() walks it up to
l_next_free_rec, so a copy-on-write write or a reflink on a refcount
tree whose root says l_next_free_rec =3D 0xffff indexes up to 1 MiB past
the 4 KiB block, and an oversized l_count lets the extent tree code
insert records past it.  With l_next_free_rec =3D 0, rec stays NULL in
ocfs2_get_refcount_rec() and is dereferenced.

ocfs2_get_refcount_rec() also passes the leaf a root record points to
straight to ocfs2_find_refcount_rec_in_rl().  If that leaf has
OCFS2_REFCOUNT_TREE_FL set, the rl_count/rl_used checks added by
commit 4ca62df6bc07 ("ocfs2: validate rl_used against rl_count in refcount
block validator") are skipped for it, and rl_used is used unchecked.

Check l_count and l_next_free_rec of a tree root when the block is
read.  l_count is set from ocfs2_extent_recs_per_rb() when the root is
created and never changes.  A root never has zero records on disk:
ocfs2_remove_refcount_extent() turns it back into a leaf in the same
transaction that removes its last record.  In ocfs2_get_refcount_rec(),
also fail if no record covers cpos, which an empty leaf extent block of
a deeper tree can still cause, and if the leaf is itself a tree block.

Jiasheng Jiang posted the missing !found check in January [1] without a
reproducer; the images below are one.  Andrew pointed at the root list gap
in Sashiko's review of the rl_used patch [2].

Unpatched, on crafted images (x86_64 QEMU, clang 20 with KASAN and
UBSAN_BOUNDS, so l_recs[] is checked against __counted_by(l_count)):
- root l_next_free_rec =3D 0xffff, copy-on-write of a reflinked cluster:
    UBSAN: array-index-out-of-bounds in fs/ocfs2/refcounttree.c:1162:10
    index 65534 is out of range for type 'struct ocfs2_extent_rec[]'
- root l_next_free_rec =3D 0, same write:
    KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
    RIP: 0010:ocfs2_get_refcount_rec+0xdc3/0x1270
- a leaf with OCFS2_REFCOUNT_TREE_FL set, same write:
    UBSAN: array-index-out-of-bounds in fs/ocfs2/refcounttree.c:943:10
    index 2 is out of range for type 'struct ocfs2_refcount_rec[]'
    kernel BUG at fs/ocfs2/refcounttree.c:3278!

With this patch, the same images are rejected when the refcount block
is read, the write fails with -EROFS, and nothing is reported.  An
unmodified tree root with two leaf blocks still works.

Found and written with an LLM coding assistant.

Link: https://lore.kernel.org/ocfs2-devel/20260118190523.42581-1-jiashengji=
angcool@gmail.com/ [1]
Link: https://lore.kernel.org/ocfs2-devel/20260710133355.7c0b0d781d148f1262=
138902@linux-foundation.org/ [2]
Fixes: e73a819db9c2 ("ocfs2: Add support for incrementing refcount in the t=
ree.")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Not in this patch: the extent list in an xattr value root (inode, xattr
block or bucket) has the same two unchecked fields; a getxattr() reads
past it and a growing setxattr() writes past it.  ZhengYuan Huang posted
checks for it in April [3], which no longer apply after this year's xattr
validators.  I have a version that checks it when the block is read,
tested the same way, if that is wanted.  The crafted images are
available privately on request.

[3] https://lore.kernel.org/ocfs2-devel/20260423085520.2180830-1-gality369@=
gmail.com/

 fs/ocfs2/refcounttree.c | 51 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 48 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6fa..39a32b5628 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -147,10 +147,31 @@ static int ocfs2_validate_refcount_block(struct super=
_block *sb,
 	/*
 	 * rf_records (rl_count/rl_used/rl_recs[]) is only meaningful when
 	 * this block is not an interior tree block (OCFS2_REFCOUNT_TREE_FL);
-	 * in that case the same union bytes hold an extent list (rf_list)
-	 * instead, which is validated by ocfs2_validate_extent_block().
+	 * in that case the same union bytes hold the root extent list
+	 * (rf_list) instead.  ocfs2_validate_extent_block() only checks
+	 * the extent blocks below the root, so check rf_list here.
 	 */
-	if (!(le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL)) {
+	if (le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL) {
+		if (le16_to_cpu(rb->rf_list.l_count) !=3D
+		    ocfs2_extent_recs_per_rb(sb)) {
+			rc =3D ocfs2_error(sb,
+					 "Refcount block #%llu has an invalid l_count of %u\n",
+					 (unsigned long long)bh->b_blocknr,
+					 le16_to_cpu(rb->rf_list.l_count));
+			goto out;
+		}
+
+		if (!rb->rf_list.l_next_free_rec ||
+		    le16_to_cpu(rb->rf_list.l_next_free_rec) >
+		    le16_to_cpu(rb->rf_list.l_count)) {
+			rc =3D ocfs2_error(sb,
+					 "Refcount block #%llu has an invalid l_next_free_rec of %u (l_count =
%u)\n",
+					 (unsigned long long)bh->b_blocknr,
+					 le16_to_cpu(rb->rf_list.l_next_free_rec),
+					 le16_to_cpu(rb->rf_list.l_count));
+			goto out;
+		}
+	} else {
 		if (le16_to_cpu(rb->rf_records.rl_count) !=3D
 		    ocfs2_refcount_recs_per_rb(sb)) {
 			rc =3D ocfs2_error(sb,
@@ -1126,6 +1147,7 @@ static int ocfs2_get_refcount_rec(struct ocfs2_cachin=
g_info *ci,
 	struct super_block *sb =3D ocfs2_metadata_cache_get_super(ci);
 	struct ocfs2_refcount_block *rb =3D
 			(struct ocfs2_refcount_block *)ref_root_bh->b_data;
+	struct ocfs2_refcount_block *leaf_rb;
=20
 	if (!(le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL)) {
 		ocfs2_find_refcount_rec_in_rl(ci, ref_root_bh, cpos, len,
@@ -1179,6 +1201,14 @@ static int ocfs2_get_refcount_rec(struct ocfs2_cachi=
ng_info *ci,
 			len =3D cpos_end - low_cpos;
 	}
=20
+	if (!found) {
+		ret =3D ocfs2_error(sb,
+				  "refcount tree %llu has no extent record for cpos %u\n",
+				  (unsigned long long)ocfs2_metadata_cache_owner(ci),
+				  low_cpos);
+		goto out;
+	}
+
 	ret =3D ocfs2_read_refcount_block(ci, le64_to_cpu(rec->e_blkno),
 					&ref_leaf_bh);
 	if (ret) {
@@ -1186,6 +1216,21 @@ static int ocfs2_get_refcount_rec(struct ocfs2_cachi=
ng_info *ci,
 		goto out;
 	}
=20
+	/*
+	 * ocfs2_validate_refcount_block() only checks rf_records of
+	 * blocks without OCFS2_REFCOUNT_TREE_FL, so a leaf must not
+	 * carry it.
+	 */
+	leaf_rb =3D (struct ocfs2_refcount_block *)ref_leaf_bh->b_data;
+	if (le32_to_cpu(leaf_rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL) {
+		ret =3D ocfs2_error(sb,
+				  "refcount tree %llu has a tree block %llu as a leaf\n",
+				  (unsigned long long)ocfs2_metadata_cache_owner(ci),
+				  (unsigned long long)ref_leaf_bh->b_blocknr);
+		brelse(ref_leaf_bh);
+		goto out;
+	}
+
 	ocfs2_find_refcount_rec_in_rl(ci, ref_leaf_bh, cpos, len,
 				      ret_rec, index);
 	*ret_bh =3D ref_leaf_bh;

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
--=20
2.53.0


