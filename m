Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155980;
	b=E+WU6kzUUEsQswPr8pt8iXOWNzZb4fxky4cFhGYxPEGSKFpEVlH2bEe5SQ4MQwErSqpC
	 r6iND0ujIE5X8o37jN4E2Wyf/GwGQBHTCFXYgrwepurtmY6LFxryHKTMPtY0dWRNB2YQr
	 2uIrmHTOIsMnMELk0RzmsIPN95dd6OrJgmPBylNHaoDLNWt4vwOnFyhxGS30xl9bRJePa
	 w999ULoP6E2EdLlaKObcMPEkb+8G9j0B5NPojUSvnM2f3rs3q3xnt6DcbTDHbnkLkmrZ9
	 btjUHIoWkGnLoqCJpihnG3GfFkrUIAY6MqeahIdQCl9xXhvXhMEAC9duRjo1nKywCoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155980;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pz8LpxHobPQuKkto8Ee444JJMlpGe+VuaiW/v2xxees=;
	b=y0gCT5Q6WsBpAQG4G5RJxpMKCH/P0kdOuRIHocBRK70ltCfBpNydMfEmw5aMs3BXOAwv
	 VcmRUpd8QxNP8TpEg8wZ/b1jK4SF97gjAlLrz4GLbgxYi/1InhBKp83FUJ2KlkLGvs9Mq
	 ZZqL042bWtboLnOk0yZ16xQ5EpeH4bZudQhtlnDhdRv25crAOQXfuh+yebH0Z2os8WOPk
	 gx1qiKgJcHTYXguQ+O4r5Nc47WTqoPpxj3/vEaCpzBsdTg1JVcHNckdCqZpvRkbeTukOc
	 nTEE/aVe+3KPw5dYxzKn6uOtV6DqdhPQ2UixA0A+FhT4I29l69tQJINSul+KZiGBrJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pSFRbEC7;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B328C606A31A
	for <ocfs2-devel@lists.linux.dev>; Thu, 24 Dec 2026 23:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B328C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pSFRbEC7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pz
	8LpxHobPQuKkto8Ee444JJMlpGe+VuaiW/v2xxees=; b=pSFRbEC7hCcn2Yh2yp
	90dOFMirHqyTxZrrvMILB5i2cac/Mzd/d9HiVXmtvgF3FFexjI6W0zpTNoyYuMTa
	OzHU3tPSY7BSn/P0EjsJBzsI1WRPz0ntjODRcGubTC6M1gHEa8d8KRoaBt4yJpQk
	k03mwvE4sOFfL6gp2ObchB/rE=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAHDY6pri1rPfNENw--.49106S2;
	Fri, 25 Dec 2026 07:45:45 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH] ocfs2: return an error for invalid migration flags
Date: Thu, 24 Dec 2026 23:45:45 +0000
Message-Id: <20261224234545.2358155-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PygvCgAHDY6pri1rPfNENw--.49106S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4kJw48Zw15Gry5AFyUGFg_yoW8Cr4fpa
	yxt3sYgF17tFW7Z3yDta1rWrWruw1fKr4Ikr45Ww1Ykan0q3W5Xas5ta4DWr43XayxZFW8
	tayktay29a45CFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joXdbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Qn7CmstrqlUFwAA3L

dlm_mig_lockres_handler() uses BUG_ON() when a migration message
has neither the recovery nor migration flag, and when an unknown master is
not marked for recovery. Invalid cluster messages must not crash the kernel.

Return -EINVAL for these malformed flag combinations and release the DLM
reference before returning.

Fixes: 6714d8e86bf4 ("OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: QEMU/KUnit direct-handler tests: both malformed flag cases trigger BUG_ON() on the unmodified kernel; with this change both return -EINVAL and the tests pass (2/2).
Patch and validation summary: https://gist.github.com/shaos26/77bd2f7f97544c1564f64df30102fdef

fs/ocfs2/dlm/dlmrecovery.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
index 7d519e31fcf17..e4292345d8e57 100644
--- a/fs/ocfs2/dlm/dlmrecovery.c
+++ b/fs/ocfs2/dlm/dlmrecovery.c
@@ -1375,12 +1375,22 @@ int dlm_mig_lockres_handler(struct o2net_msg *msg, u32 len, void *data,
 		return -EINVAL;
 	}
 
-	BUG_ON(!(mres->flags & (DLM_MRES_RECOVERY|DLM_MRES_MIGRATION)));
+	if (!(mres->flags & (DLM_MRES_RECOVERY | DLM_MRES_MIGRATION))) {
+		mlog(ML_ERROR, "invalid lockres migration flags 0x%x from %u\n",
+		     mres->flags, mres->master);
+		dlm_put(dlm);
+		return -EINVAL;
+	}
 
 	real_master = mres->master;
 	if (real_master == DLM_LOCK_RES_OWNER_UNKNOWN) {
 		/* cannot migrate a lockres with no master */
-		BUG_ON(!(mres->flags & DLM_MRES_RECOVERY));
+		if (!(mres->flags & DLM_MRES_RECOVERY)) {
+			mlog(ML_ERROR,
+			     "lockres without a master must be in recovery\n");
+			dlm_put(dlm);
+			return -EINVAL;
+		}
 	}
 
 	mlog(0, "%s message received from node %u\n",

