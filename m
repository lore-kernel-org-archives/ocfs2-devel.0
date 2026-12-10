Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886075;
	b=Y1jshyXRTpVXvgMVOjlauJmAYwAI6BhcwaZUMfiY+1/NLZ7jvGQUQep71daBeGYMYVoZ
	 B2avfmRGGst4aBrMHxvQOUmjUodBuHv72ewoFsPSDewgR8fTijprNkBWcV3eLDlCL3Tg0
	 3ASqym1vCKGvwibb2KQ0Nbl/Xiwy+X48229sQCT1s3IiC9818cbOz92uDvt+sUWMMl7iV
	 m1NirkBVokCptKXb+G5hQ5wENNOeQQOMoXKdWEbOUKDcqiFRaJtSVlCgdks2FCxxzsf2a
	 x6jzGbN8spzDuxJmD4gblJdrf2Q39W6TM/68bXuckWUjTGK8DyBGQtiRmZzoIgVOmQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886075;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bjBG1/jh8gn1CuG0CYokUqb2DJgM1uoiT2TNCUayBaY=;
	b=n4Ix68dOfGZvr7xohJe2tjlJkw3aGKjzbjY//w8JFgCAAKQzIZhCxMj4wfeqZg+6iudR
	 1d8yaCCMt2EPw9F7xsmkBcmimW9ZJTQuIQ4wxmauiSQxcOD2Vs07iQjRXwFW2oZSs0/tF
	 LV2+VVt1q45Uz3WHhhij+szn7uEGaFByGomg+h2ju9IYGAFiGh+3Ei8iY/wX3sKHzGSoT
	 DxVvBBw46hqWnmcjS1uiDLlBdPGe6cdUwMGdtlJu6nywXLPBhEC2ZwMdF3WS3m+cnEE5j
	 BHTZXB+TapSvVIpWKHFGkNyenxOPH3nkf01C6d4+lIpRkHAeU10nkSJJVgNLYjSMEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=csWjnUDg;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Nv4qs1qA;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E800606A31D
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 07:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E800606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=csWjnUDg;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Nv4qs1qA
DKIM2-Signature: i=1; m=1; t=1796886075; d=talkjune.com; mf=PGIxYXVqNTZl
	MzRzeGdjNGR2bHJkdXdlZnhrbzRiazNlM2VsNWl2ZTQzaGFuc2Nma3hjNnFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PG9jZnMyLWRldmVsQGxpc3RzLmxpbnV4LmRldj4=; s=
	cf-bounce:rsa-sha256:N8TB04RjdH6SO5GJaQsqmekX53JG+GzvCT+ZXV5a8sDox3plg4kr
	QlvzI8Tw20JDGIw4QEtw12RvBEbo7QRHMh2sHRrcaMEjRe0JGq+NyTr8E666eHiOTZMOih7M
	Gj4GidaP1r4XNINBgWfGgbzO0jpHXbrUQt4S4ibF+qkNSx2QmNOGnNi5evSzcGfDrcvOKaPj
	IDk01FaStD0uF0nWkbChzPeUZeHVZRP6QodQgaaLi/Byr95E+ul0WEHUhq3Rtublx0idM589
	TeO7/lxkwBgU2AyduVo9KI2WPGvGdkI4NFg1zSpoB56BTXv4aM6qcy9JATJpIJ9sfMYLL2mv
	jw==;
Message-Instance: m=1; h=sha256:9YHvuRwbhh61J5amF0YQW6M0g/Qyp09xQcbRBNOZ
	4Ro=:H8q0zW9X5DVZLXwdqgaRlTc+N2dvJzLWTmDz1pjse6E=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796886075; x=1797490875; bh=
	bjBG1/jh8gn1CuG0CYokUqb2DJgM1uoiT2TNCUayBaY=; b=csWjnUDgeBfa9dPeGla0vchirQd
	lljpGPiV0mJYelEa2VXta62DaGtnFL0d7TeEnZTotCOMoiD+NDSppj7iPFkZ9YrV5o43Q74GLjW
	3NTWVtxRiyn5YH+pJdqjQjpd3yCuY99P4WV0L4nedaGyEruQ4HrRoZfVfIXvBYMvIQtILYULZoN
	4rnc1RZ6byhCcP1yoj2kRa9Z7xv4QLJuEcw5yxHyrGqrejLJpNB75CekPPMiLRr6SPRtHenExP7
	Kr1Fs/xpyR0EuQHsHrsla/oPRAEZsfGLNNC8oW/0eAwkLZ0fVaKn4javqlLc6/n27AsUcMUbis2
	2qLdJT4iClxpf7Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796886075; x=1797490875; bh=
	bjBG1/jh8gn1CuG0CYokUqb2DJgM1uoiT2TNCUayBaY=; b=Nv4qs1qAQ2EHGWZ/e8dcQCG6py7
	K4iC4DHJ9/85gazPHo7PBfI5elFn1M9JCDY+knUMkyflFdiS0fIUmHX3t/44zfZTJT1KnmJBAVW
	ab64vFfdrUVqKb+3OdwBV5sohnLt13O44V+66ztEGJNF/daCmapKWRmPHjuLFjpSU/IFIlkJlfg
	cipEsC6jGIcvfFw6y48zlB3gg28yoGJkzRSQJzs9piFwj5otl9kQPJ0FGGBH4RnkBXIdiPb/0zc
	pyOS0+ep+130EaGGGgxpaKxejwQg8BB+yDjzpSPfkj9y6tfo8DYciGfSffTVrWcruStLEtKSuRf
	j8GqgP5c1Kj/9gw==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <R6eWgzA9YeOO7e42o6uuK4vt8ZGMaORd5K7H@talkjune.com>
Date: Thu, 10 Dec 2026 07:01:11 +0000
Subject: [PATCH v3] ocfs2: validate the extent list of a refcount tree root
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Heming Zhao" <heming.zhao@suse.com>, "Mark
 Fasheh" <mark@fasheh.com>, "Andrew Morton" <akpm@linux-foundation.org>, ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org, "Jiasheng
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

Check l_count, l_next_free_rec and l_tree_depth of a tree root when the
block is read.  l_count is set from ocfs2_extent_recs_per_rb() when the
root is created and never changes.  A root never has zero records on
disk: ocfs2_remove_refcount_extent() turns it back into a leaf in the
same transaction that removes its last record.  l_tree_depth must be
below OCFS2_MAX_PATH_DEPTH, the size of an ocfs2_path: ocfs2_new_path()
enforces that with a BUG_ON(), ahead of the ocfs2_error() check in
__ocfs2_find_path().  In ocfs2_get_refcount_rec(), also fail if rec is
NULL (which an empty leaf extent block of a deeper tree can still cause,
without rejecting valid lookups below the leftmost leaf's e_cpos), and if
the leaf is itself a tree block.

Jiasheng Jiang posted a NULL-deref check in ocfs2_get_refcount_rec() in
January [1] without a reproducer; the images below are one.  Andrew
pointed at the root list gap in Sashiko's review of the rl_used patch [2].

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
is read, the write fails with -EROFS, and nothing is reported.  So is a
root with l_tree_depth =3D OCFS2_MAX_PATH_DEPTH.  An unmodified tree root
with two leaf blocks still works, including emptying the leftmost leaf
and then reflinking a cluster below the remaining leaf's e_cpos.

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
Changes in v3:
- Reject l_tree_depth >=3D OCFS2_MAX_PATH_DEPTH in the root list when the
  block is read, since ocfs2_new_path() has a BUG_ON() for it ahead of
  the ocfs2_error() in __ocfs2_find_path().  Thanks to Joseph Qi for
  the review.
- I could not make that BUG_ON() fire from user space: copy-on-write,
  reflink, hole punching, truncate and unlink on a root with
  l_tree_depth 5 or 0xffff all reach ocfs2_get_refcount_rec() first, and
  v2 reported the depth from __ocfs2_find_path().  With v3 such a root
  is rejected when the block is read, before any path is built.
- Re-ran the crafted image tests and the leftmost-leaf regression test
  under KASAN and UBSAN_BOUNDS, plus copy-on-write, reflink, hole
  punching, truncate and unlink on an unmodified tree: no reports.

Changes in v2:
- Check !rec instead of !found in ocfs2_get_refcount_rec(): when the
  leftmost leaf of a multi-leaf tree empties via
  ocfs2_remove_refcount_extent(), l_recs[0].e_cpos is non-zero and a
  later reflink below it validly leaves found =3D=3D 0 with
  rec =3D=3D &el->l_recs[0] so ocfs2_adjust_refcount_rec() can lower the
  leaf's rf_cpos.  Thanks to Sashiko AI review for catching this.
- Verified with a regression test that empties the leftmost leaf of a
  2-leaf tree and reflinks a cluster below the remaining leaf's e_cpos
  (failed with -EROFS on v1, succeeds on v2), plus re-ran the crafted
  image tests.

Not in this patch: the extent list in an xattr value root (inode, xattr
block or bucket) has the same two unchecked fields; a getxattr() reads
past it and a growing setxattr() writes past it.  ZhengYuan Huang posted
checks for it in April [3], which no longer apply after this year's xattr
validators.  I have a version that checks it when the block is read,
tested the same way, if that is wanted.  The crafted images are
available privately on request.

[3] https://lore.kernel.org/ocfs2-devel/20260423085520.2180830-1-gality369@=
gmail.com/

 fs/ocfs2/refcounttree.c | 59 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6fa..7e2e88b84a 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -147,10 +147,40 @@ static int ocfs2_validate_refcount_block(struct super=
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
+
+		if (le16_to_cpu(rb->rf_list.l_tree_depth) >=3D
+		    OCFS2_MAX_PATH_DEPTH) {
+			rc =3D ocfs2_error(sb,
+					 "Refcount block #%llu has an invalid l_tree_depth of %u\n",
+					 (unsigned long long)bh->b_blocknr,
+					 le16_to_cpu(rb->rf_list.l_tree_depth));
+			goto out;
+		}
+	} else {
 		if (le16_to_cpu(rb->rf_records.rl_count) !=3D
 		    ocfs2_refcount_recs_per_rb(sb)) {
 			rc =3D ocfs2_error(sb,
@@ -1126,6 +1156,7 @@ static int ocfs2_get_refcount_rec(struct ocfs2_cachin=
g_info *ci,
 	struct super_block *sb =3D ocfs2_metadata_cache_get_super(ci);
 	struct ocfs2_refcount_block *rb =3D
 			(struct ocfs2_refcount_block *)ref_root_bh->b_data;
+	struct ocfs2_refcount_block *leaf_rb;
=20
 	if (!(le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL)) {
 		ocfs2_find_refcount_rec_in_rl(ci, ref_root_bh, cpos, len,
@@ -1167,6 +1198,13 @@ static int ocfs2_get_refcount_rec(struct ocfs2_cachi=
ng_info *ci,
 		}
 	}
=20
+	if (!rec) {
+		ret =3D ocfs2_error(sb,
+				  "refcount tree %llu has an empty extent list\n",
+				  (unsigned long long)ocfs2_metadata_cache_owner(ci));
+		goto out;
+	}
+
 	if (found) {
 		ret =3D ocfs2_get_refcount_cpos_end(ci, ref_root_bh,
 						  eb, el, i, &cpos_end);
@@ -1186,6 +1224,21 @@ static int ocfs2_get_refcount_rec(struct ocfs2_cachi=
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

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
--=20
2.53.0


