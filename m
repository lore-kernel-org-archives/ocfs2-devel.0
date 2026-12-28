Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462349;
	b=Rr/ftw/udndDo2GS2Rqk459mpp3YOsbjQhGDI8TjWa0DATCKfMNN4ckv89eThyH/Cy1c
	 g0UprullXkd38ni5IPN9nsjONNRtlkneE48+64aItekcTWMPAEj99GjmiWii8X4tjfMHv
	 riS6eBIXJ71lgr/V4qMRUFERCxuHfMknRTFhGjcb+81ZGS+ewi0Z5jVYxg+4wpBjXxvyt
	 yaGi6gBuqDkx9EOYsG3xAIYF/WcoSc3TB1ytlna29dMKBbopEV3Aei3h8uijBnrfWCnR0
	 u3dRQbxLEqLLkaVGhkA6HM5IIHSNuzqstblLbM1QG2O9NFsyeXlJnMs/UPCvedpYiWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XUkJiy9oA5aaqxu3jxze/pSn/z0TrcE2KykaH//zr/Q=;
	b=AhMVByCXg86mG0SUwtSPpTvu5ZOFEAC3iRhHq1IwnvWF4y/W7ZFnfPzqNz5MNyfeJ4D3
	 14Xcvz2xUUXDgACVot9SAAKKCmkeL5GubqwdKFRiGijLxk53rm5hezFRctGk3+PtVfZH+
	 noS0gGVjj57qjtlTPu1zWaMvi6QzxcTCbLeBxqmtA8dXyU6asLi8kzLfREOaksgfakI21
	 jJh0aeLNopscZvh/9nT4JbzSnG+/6C1cII9SfFdrD1URhBE+vA6evWZQYBOIgfN3k9mXd
	 zUcYRAfR/1m0II1csMqveiQzStTde6nMkxXdGGui1AjrB7HaeinCfnq7rA3Ekzr/NQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eW1SANS9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFE6606A69F
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 12:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFE6606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eW1SANS9
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-5863053fbfdso3228563b6e.1
        for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 04:52:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462348; cv=none;
        d=google.com; s=arc-20260327;
        b=IKF0j3SqRp83w+kGcz9PkzOoCCwZZdoWEcprojkdra+3pV9yDzA7LuBKWNhwxkDY72
         +Kes9wXubNj7xDeZFmlV38Q+9hKTHsMqo7Ni1TMn44NbIczYYCv+Dc0KygKs0n28SCWG
         ie7q+eIWJAS6ZfmEepeTa3xidZAfRleTNO7P8BvTpXKg31ERbEtcD61mQEPgOddl1G8X
         sDcNqXiger+LeByKgEdqRVQ2DPOOrinUX+JjvDw7uDAA42lE27DvOOIg8iZ4WIKvI+jU
         A4wO764HWKNO8sVW5rUrfUflKp2ksI8vgqDL7uTiMTc/eYklgz1P+5KBb2PHuWJT1a+0
         ZCxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XUkJiy9oA5aaqxu3jxze/pSn/z0TrcE2KykaH//zr/Q=;
        fh=O94ga/28Mjea20R2Oii4cpl1KxvGmd73BEjGJYPiTD4=;
        b=SK2kZxmDMtghjmT5hYS+gbi40HxlvJoEklTB7skwISbdfEDZGBaf3/K9axS3LYSmI7
         o3ao/8tnG0v4KpmvCo9cCj2Gr9Y8AyGyc/HMQn1GNBwqLCVFdULtAWXIVXK9fTZle/Qh
         iO2LD3lV3yUMvc92jCuYam8CHtsoEppShaxSRhVazteKLFYuUev3jELgDcWP8rUiV55/
         OnshmOMUE+bbL2yUnMi9jcTQJIWvqrL9Fs61UU9Okv/cO0qtf1PhcwBT28b2E3PZruyq
         u8QaJvPA3ongS4NjTAOlTVqIqiF5OqETnXbo/oDVr2MitBWML3SHEaIL/t64rB1ErJnu
         /vPw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462348; x=1799067148; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XUkJiy9oA5aaqxu3jxze/pSn/z0TrcE2KykaH//zr/Q=;
        b=eW1SANS9KvS7WYfR1/+2KRqidPug3IjMSCTVmiiEzQo0k7OYkJNagN/duPVkMmyWXd
         OU9qhZAjDq0j9tFWkZoH0p3Iu314w5NIGGbxoTw+fmtVfFHO7qsgYCXMcuUUYUTleNAp
         r3tBfijul9BFOduSxA/aN3mbLXTmjr3L6Wg+CHtIf48Ierv4ys8PpzWe79eq77Fmfomw
         ZJ4uROAxqb9hP3uCZ72TLwMsbghrqldjBu24Ks+s+qAqIppPneEt0kTQQEBW1ETnHbUM
         rxStJsB/+VkbeSvTBovCOYbQp972cWwcGplOZk/1KiJE5Da0KercRoiGxEAURTVJ6ynO
         yesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462348; x=1799067148;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XUkJiy9oA5aaqxu3jxze/pSn/z0TrcE2KykaH//zr/Q=;
        b=fETGA5Dp66c/qPihgwdPgD4TAMjnkot7mHfQ+If/4DiH1E3R4ZAVRp914gwQkDV/6k
         mUJy5/yi8DFWl+ArVedX3ePFB75qVIFk4Vp8gYDSS0JKSVlN1f8ufjQPu1GzSS4//+KP
         mSlbqWeqn4KfoXxj6mLZXuVjts7WIrBdQTel23GVg4Kc66JORFqBW/8F415n0grxsflF
         fsGyJGgez+qLyMquPl45l2/sS4Yk5EghWyL/0Wnp6ZROlb3xgwKWRXVDcbNGTuK5kctx
         D9ebRFhZPJFZfN4D0WD6u8tH55jMTnCnEiL5O8VUTbho17ZvKcY6I2sg00+5J5hcjkZu
         nGcA==
X-Gm-Message-State: AB4q+uGQ0/Gy9TPQovph/K79sfGXX6v0RK97y4oZbOsaLoJjqDinlsnk
	IFMACtHvAjrlXICqzVjlfzfx7DavOR6ODeeA5sWM30w7vFAHvPcRNxTRR/Uo4HkKKcf1R4qvBdN
	PXu5ACObhKPAqSliKaKS0SqjLyUk9Zr1CL8X1
X-Gm-Gg: AZFdTZeqQpQsh9unTpEYjNKIICUdBnMLSU4R7D/nWmt6FHUTy6urGS34CAdclDwjXb9
	tREKisRwCKJiC/XS44s+okfvk3DVLFIffC4I3et0zJFHgI2w3XolqQIPCkfmOny0yFYG9/NBGvh
	S6ZWviu6DrciIg6lO9tE4ycWCVIAKwD/GzqoLcr2TzfQbnKilKppQrwpJjTRjWwpQ9jB0GHzZX3
	k5BqUwDbnbou0L6tZOLpkbWocEj9tYjEh6yKcxiHSafoTmi+5Gs1+0t9nhdvaSHcWhL/skLODZ9
	fcG3PeQGdjvBXzJis1jaoSnoCbJon6lYqIwnfMzhIyZVBUsprHa6ain9vDFexX9EIHDclaNm0RZ
	S33Cgjr1ho+JAONMh36tq1iqvnIWuSbSESZJOEXICZz5JtvKk1aw7z27o2t4Ci8IIKNbk18sa8Q
	ib2rrEVc9LO6jEhB1FB6PqVwVyJ6if+v2Co9pd
X-Received: by 2002:a05:6808:1246:b0:580:34f2:7f77 with SMTP id
 5614622812f47-5899c7baed4mr15717594b6e.10.1798462348323; Mon, 28 Dec 2026
 04:52:28 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 07:52:27 -0500
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Michael Latman <mlatman@gmail.com>
Date: Mon, 28 Dec 2026 07:52:27 -0500
X-Gm-Features: Aa3M54q2_1iOSPXij2zfN56G3gLp_Ygzx3l9vdaX4Y0LYP619SIJYopBfrwY8g0
Message-ID: <CAM6z+4LoV=yDCzetR394DWNJsf+gBdhiJEN0ChgbC1er1=1XVw@mail.gmail.com>
Subject: [PATCH v2] ocfs2: skip reclaim for discontiguous suballocator groups
To: ocfs2-devel@lists.linux.dev, Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Heming Zhao <heming.zhao@suse.com>, Su Yue <glass.su@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

_ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
to the global bitmap starting at the group descriptor.  For a
discontiguous group, c_total includes blocks from all its extents.
Reclaim can therefore free live clusters between extents and leave
later extents allocated.  If the range crosses a bitmap group
boundary, the bounds check fails after the group has been detached
and OCFS2 can go read-only.

Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
suballocator can reuse them without queuing reclaim work.

Check the descriptor again in ocfs2_do_suballoc_reclaim().  A stale
work item identifies the group by block number, which may have been
reused for a discontiguous group in the same allocator.

OpenAI Codex assisted with log analysis, code, testing and the
changelog.

Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
suballocator free bg")
Cc: stable@vger.kernel.org
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
Changes in v2:
- Skip discontiguous groups before queuing reclaim, as Heming Zhao
  suggested.  Keep the worker check for stale work items.
- Shorten the diff hunk headers to avoid the line wrap seen in v1.

Tested in x86-64 QEMU guests on mainline a79543c10b20 and with a
backport to Ubuntu 7.0.0-1021-gcp, which reclaims synchronously.

On each kernel, fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT errors in
each of three unpatched runs and none in three patched runs.  A
separate boundary test on each unpatched kernel left the file system
read-only with 1024 errors.  Both patched kernels stayed writable
with no bitmap errors.

 fs/ocfs2/suballoc.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 8c7e7b5..653e148 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
 	if (status < 0)
 		goto out_alloc_unlock;

+	/* A stale work item may refer to a reused descriptor block. */
+	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
+		goto out_group;
+
 	main_bm_inode = ocfs2_get_system_file_inode(osb,
 						    GLOBAL_BITMAP_SYSTEM_INODE,
 						    OCFS2_INVALID_SLOT);
@@ -3119,11 +3123,9 @@ _ocfs2_free_suballoc_bits()
 	fe->id1.bitmap1.i_used = cpu_to_le32(tmp_used - count);
 	ocfs2_journal_dirty(handle, alloc_bh);

-	/*
-	 * Reclaim suballocator free space.
-	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
-	 */
+	/* Reclaim can only return a single contiguous range. */
 	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
+	    ocfs2_gd_is_discontig(group) ||
 	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
 	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
 		goto bail;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0
