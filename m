Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653411;
	b=QvV7vlOfYOYI6RMgAJmfZAz2scYcSVWTKbrzDgbKzJCUgVUcqHdYELZBHDD0E1hITKkK
	 myTyq3D38lmKXhJ1hWA6UCH7V10wIx/QtVHcy5RlSfgPV7+FznGgTBT1FSn8S2HMLybMV
	 sfEb9B+ursJIkcSd6zFsAqq5O5QbR+sUPjJlkf+vm535Ve3TVyjAG78+7v0htvXrDVq0J
	 8SLPM/we3s42y+P2gSM/uJUOIOEN93SBfizq4V+KyNRadahDvfuAmXgSoZ+9Ogq9giQ6E
	 MYYy+ln/b4kPylzTGd9/PM0sb9K0lOqNnpWrPBy8kAXEdhLnAg5wmOuLztkWmek41pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X2Jw06FClPJgk3iWtH2O2o52w2c6JyLpa7sid6CPnEg=;
	b=fzjgFMeoQ4SoXfbDZVqGdcHWiLlxd3forFKNzG+a7yEpeALGwGYFzZsCSZsp4RPuWDBT
	 68tktjircjmzUM9QZsbGazv9lf9vIws04HWnk+/DHjYTdUX4r6Pi5HFKFg9mandtUYGtr
	 Y9YtOCCl1r2hxTVxVv5FnLuMahN9Jis3UMJL5xBsG3dawIEmugUC6Nft/hJlMP/gklM5x
	 qheatFU1PPszRXtRr8HyCw6k+0YBDCjEfjeXp/vua1y8T8Ma4Abv7Vey9LWe/Gc0YkK5c
	 ziEMz16yAABksHY875+82Z+X+z8/14IxmTrXt9kxWP0KnLny3JlhZ+9CHiKXHsL2u7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=nPoxej90;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4988F606A32F
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4988F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=nPoxej90
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b6fc6923f7so21244177b3.3
        for <ocfs2-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796653410; x=1797258210; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2Jw06FClPJgk3iWtH2O2o52w2c6JyLpa7sid6CPnEg=;
        b=nPoxej90nBQ1S2A8M0c4jBz+Jcd6ZijIC6jpbGiLQPel4vuE1i+kDgA6Qd2mpTpSVJ
         ai51Lmws5lfnQQltOsyDMks1ebiAJn0FYuXRStq7JLzN3/1aK53kWvmx5weAC0EFjmNn
         2F/HjujO6b62I+3174KnCc71pqJd1TR+Y+7MG+VrDtVotE7dYgzZVN+sl+HhKlMqp1D8
         G+0FRd/5t9GLcogJi2FdlBbSD1EXd4c09ZtYh7Nl13yffWjAOY9j2DX79CkhGBsSashv
         y/wU+4chFwAm4xjEuTNUjDqBOGNSRpHpje7wJ4aOMhAq9bj/wKRqliNzjGSVa3iocirI
         SpSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653410; x=1797258210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2Jw06FClPJgk3iWtH2O2o52w2c6JyLpa7sid6CPnEg=;
        b=Jq3CvcKx8j6vixO8JOabd77mQpX2Pm6wShE6Zvku+LDDjsu6n8IWtjHZ+TrjJfNvYv
         0Pdmo/zomrar4OxlkwVx+GQBXZ5uH2vZ+LILXt5TDFM3VDeulxOxvhsSwm2kOsMVK1vG
         43QMhArUg/1sgKrpCZuvSInSTYcqGsT5wWFaD7VZNFL3prfVkmXe6UkzBS1Uketv9Izy
         Kk9Ftig8/Jy4FZGo2eXrTr7uq9Rkh45TCtd2kAACXONROvLXGjljlk6bpovy1IZ82ewz
         PbAU/GmMX3yfuXqvAD4euhBZbtLT6v4+pTz9CDBgccZqh8bOnvGrpmjc4Y5JEh09onNn
         sRCQ==
X-Forwarded-Encrypted: i=1; AL+hErFqzV9veZWs+KwMIZP3EhKw6yEu+bbm8dPi25Cz1QM0bHUuzBNbGOEcw8XWdvJ1UAcuzCLd4XRjydrrMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEnC3bvGGDchFRfGCM2QEJZvN61igyItjkQo3qUGJi89OMV2j/A
	8awrZK/fzUkjsTUxdfqQPnewG+RT0Thvs3DbKAqNtuPJ+XYIaJ0I/A5DKWEfWLfylw==
X-Gm-Gg: AZFdTZcUPxTr3iV/66JGwdb5fE/WTYeiApqEzc9zwsF/hB76xleMEcwDC2SQVPQGHpI
	qJoucDAMSDVOqQOROIvqMXENopFgnrRHX28FIyY6pA9CRfsQ7Xno+eDxbCno5UJs0mfkd3IYFNW
	uch27Ek0Bz11zmYl1mJUn5/iMQyFO87RRwJGMgX45bg7bkqDFCQmMZ2axPqo68RklsOofDnoVqv
	drp7wQ+q22o8eIM9MEDRHTuQBvKTDK7siZLY33AydTWPIOu9U2AlsIBdLPcgHE/ZmL5BsJ8BSSt
	Bhm4jgAqj2nZaGlx7ialGV2xbITqNqyG2jENzevgfOM19K9Phu1cgPEhMGXVk5vefzRPcY3g4Nz
	Z8yb2g5vPtcHyxQGRvzGDb6lf9DqwrATOeweu6GGxWsEr7Dije+mL1qCjFq9Nb2h07lbTv92p1G
	Rj6g8JpC3b4oLAmTPdDHU1VCLpU1wejEqm+bBFmWUfZN156pTygbeY0iOyqgtXVS4Nq1mCX8vNt
	+5J6y8tDovdiNfx70oJc+eaE2NmGZFFsZ60bM45fBPg1X4GcHitxOOKehsLl7jIzzYjHox0ZXKM
	bocMuXw4oJtclzuNWSzZBRRgy89pM5VgynGJpOwuObBuaRcA06SCRA==
X-Received: by 2002:a05:690c:e3ca:b0:8b4:fc74:a00 with SMTP id 00721157ae682-8b660d480bamr53240227b3.27.1796653409958;
        Mon, 07 Dec 2026 06:23:29 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db4df7sm46026727b3.32.2026.12.07.06.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:23:29 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Edward Adam Davis <eadavis@qq.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ocfs2: do not reject an inline punch that ends past the inline area
Date: Mon,  7 Dec 2026 09:23:19 -0500
Message-ID: <20261207142319.1356204-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe
overflow") made ocfs2_remove_inode_range() return -EINVAL when the range
ends past the inline capacity of the inode. However, the data of an inline
file ends at i_size, and a range past that is normal. It works on extent
files and on the other filesystems.

As of now, fallocate(FALLOC_FL_PUNCH_HOLE) and madvise(MADV_REMOVE) of a
block or more on a small file fail with EINVAL and leave the data as it is.

The issue can be reproduced on a default 4K volume with:

    xfs_io -f -c "pwrite 0 3000" -c "fpunch 1000 4096" /mnt/f

Before that commit, the call returns 0 and zeroes 2000 bytes. After that
commit, it returns EINVAL.

This patch limits the range to i_size and the inline capacity, and returns
early when nothing is left. Both ends then fit in the unsigned int
arguments of ocfs2_truncate_inline(), so the overflow fixed by that commit
does not come back.

Fixes: bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
v2:
- Also bound the range by id_count, so the fix does not depend on
  1524af3685b3 in stable trees (Joseph Qi).

v1: https://lore.kernel.org/all/20261207051500.949104-1-hengyul@cs.unc.edu/

 fs/ocfs2/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 82c88fa8e98f..0448d157cacf 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -1825,15 +1825,15 @@ int ocfs2_remove_inode_range(struct inode *inode,
 
 	if (OCFS2_I(inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL) {
 		int id_count = ocfs2_max_inline_data_with_xattr(inode->i_sb, di);
+		u64 byte_end = min3(byte_start + byte_len,
+				    (u64)i_size_read(inode), (u64)id_count);
 
-		if (byte_start > id_count || byte_start + byte_len > id_count) {
-			ret = -EINVAL;
-			mlog_errno(ret);
+		/* Both fit in the unsigned int of ocfs2_truncate_inline(). */
+		if (byte_start >= byte_end)
 			goto out;
-		}
 
 		ret = ocfs2_truncate_inline(inode, di_bh, byte_start,
-					    byte_start + byte_len, 0);
+					    byte_end, 0);
 		if (ret) {
 			mlog_errno(ret);
 			goto out;
-- 
2.53.0

