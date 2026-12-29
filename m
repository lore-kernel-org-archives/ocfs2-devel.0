Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510695;
	b=bfOucB3fC7QZUJOClJ8JNLw7zJRNgl5/W6X6tXamZeFFn9J6r0wt59K5IDruefMj6syA
	 zK/WHLZkTNeSc7jbPmwwSBZmiSam/Bo513n+XPh1on+KkVUjfe4JA+WizQmIYozB6S3kI
	 320px6edPJqFmc7zttUnYGKjVvke5gjmB35dNCyuhHPiel9zdpml44LSITaYFj1HO2gzr
	 fEPedaiT9nGxHk6eC7qHWKnxAQByXwI2sPak555lOxrj6mb4G2Hay2RMVridDQNwjSyXa
	 EzBzF0WzKFzhvSWqcB3TgR4XRVSuPiHpyWWJwo/0Fqsd2gKZiR2nh76qXj6L/6+/pbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tNgh/eoh+p/u/kkL0JNBvCcEVvhlRmRNSUzshBix4vQ=;
	b=YbaxsT6isfUEkiMC6q/dTYZlLvzCzC7pefyAUBAOWyKSbdRgakZS25MB+yZByO8Z+v3A
	 fHnTTEZLxmaJVEArBE8xKzYBKPYSAjJ1zrWF1YrbHxZC8jvvRU41a2T38ODm2ramN94S7
	 1A50NkCoNb0s0FJpBkW+0K9O0gW7WH7ULM8NWqMooNapiyIToi4L1Zp2iOHLjlhJC+C68
	 FWYIAWap3YKvUCxSauFdSItyXhe9ygta1AgD0De8yyP5emgsIJjAxSPNbr7U1PJc2UscY
	 xYWlVVKM6j9fy2UQP/jFx7S4fAGTwt3aRmvfIhxJoEPEw69Cd/H3juPXpf1fDzCap5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GExt/sHd";
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA2F606A335
	for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 02:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA2F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GExt/sHd
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55eafee7931so83131441cf.3
        for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 18:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510694; x=1799115494; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tNgh/eoh+p/u/kkL0JNBvCcEVvhlRmRNSUzshBix4vQ=;
        b=GExt/sHdPgeeqYMq89C+XZqv0s23gr6mbr+Rk1idSh4u1U4YAl38426o2mmPFpN28w
         XwKvsKH+A9aGmOIQc3O6c/nlwOYTng36kVw6eHINN4n03JltM47sKYRmhcpl2s3uTasN
         ljo3vflm4NN8y9Ct3W62062054dhtf4SeWYgrHeRrwfV6VbT1Q4xuYSmUF0uq3IXdEFd
         gKOF5bL9wGZ8Slmeq/6c37FUp5Lx1S5S5LCC2+Nc1yXCDQjnjfirzkorsWTy7KCDdMFP
         2q4OWETcXcHTodyZHwtG1wGQRRCV+/eXh7HoFidcjxYXINPnzIZy3Vra2CPjprTwQeYa
         Xt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510694; x=1799115494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tNgh/eoh+p/u/kkL0JNBvCcEVvhlRmRNSUzshBix4vQ=;
        b=BbYZwkkVtS7pEUiqMuD8RYioiyobZuuk7BB+undYn7ZfabDN7krIT/Ykz/yLi7pLOG
         ilvtmk2Se0bFZZq+eCKdDfqzp75IfX3NX0leiRAR4EZY4wdh559vjY6cUfb+5vfi6abt
         ii/R1IFRd/LBA8JBFir5dn/H/FX8cZSzQioUfh5DmAe3CS9nCee3sZosYuIOPH6UxxhD
         SbMyc1VBDb/RjDEmTpRCU1O70PloJVzKsc2A/6hzD3NR/cgHXB+tc1Uha/Js0unpHRLE
         V7FbGwjhKrSOd4iRTKHQq6wRW3jHVMTFGgsUAwfSZZXb6PuP0jeDPOj2qLZblBPCXkkf
         3qtQ==
X-Gm-Message-State: AB4q+uFVNBb4K16aoTSrgpjbvfxCHBkyvAl2ZXLxJUJwUAhSk0pTCcAc
	+NwXq+itYE2Ey47fKlFsIDVhwZEwdSdlRSULe/jx2o/KDv4Imll/CCsXbz+UjAFr
X-Gm-Gg: AZFdTZdfwcPukkZo/fPs0WC9EmpTr60VqB/EB1keKeGc9s5LQ5GrJkRx61dluSDPExJ
	l7CNzWVKOMn+mKRP2ZzWhmOVJ9M+rkW6B4029xbqgfhazVzBnoG8I0WL28NSvRP/Iajoa4bHxaJ
	1b2PvPVvH1XIDDY98tHBC2vKDw+cb2ftHE67ovdiDcNKpwHvIs+0rDHQ/oehxaH8/823VFwnhUc
	b/lM0xo9CPcTOzdo/BSZ5oAlDgxNSy3QY0D2TLJ6HQZtnvsj3eFTKJ1/2jDIaFsuM9Ca4JBopfj
	+g6f6nLk9HQbZwygskoqjc509YZoxy+e6QeiI1k5lvCUWe6hpUMzbULPtaDyKK4Wvj1TlqbL6rV
	Hbg+uiZ1f+Co6A1t703Qm2QIt15Xo/GIrScPCUeOr0oCLt6chG94c/8i2pnc/LMyKuTaypFMsew
	4xC8vBm7dRtvhdZ3mNOeZ97ILBXa+OtZU53pdY54jZBGUUSOt3oi1FtVLD4h+Ebv3SbHGUn3C5n
	FaG8bmSRQBEgXB/gBR/3dCuQRR8aD+7gUB4oyibde8fcwpwsemlCbrEEbgGmHjLcjWIkqVWvO+B
	3byqt+Z4y6tvYG/h4xLlfR+WFpmzhtTtDLWa4tMMmKqZZcGJt5cbFz2Dhm4NDA1L4C1gwDjfQ0Q
	mOCM2WXNnh0I5vFZkpLk+n35WLio90sCcHJAdgFTwH6QvTIj9HL4ZNKxv3Za207aM1ESMlX2z5+
	cPAJU22FoHLKRfd6Zc1YON70jOAAsAtmXZYDH+64+frw==
X-Received: by 2002:ac8:5f95:0:b0:560:1f68:e3e9 with SMTP id d75a77b69052e-5608f4d822fmr392469531cf.39.1798510694204;
        Mon, 28 Dec 2026 18:18:14 -0800 (PST)
Received: from t3-latman-hub.tail9874dc.ts.net (41.114.70.136.bc.googleusercontent.com. [136.70.114.41])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66c3c0sm247700911cf.21.2026.12.28.18.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:18:13 -0800 (PST)
From: Michael Latman <mlatman@gmail.com>
To: ocfs2-devel@lists.linux.dev,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Su Yue <glass.su@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] ocfs2: skip reclaim for discontiguous suballocator groups
Date: Tue, 29 Dec 2026 02:18:11 +0000
Message-ID: <20261229021813.506729-1-mlatman@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi Joseph and Heming,

Thanks for the reviews.  As Joseph suggested, I've split v3 into two
patches so stable kernels that reclaim groups inline can take patch 1
alone.  Patch 2 is for kernels that defer reclaim to a worker.

The combined diff is identical to v3.  I've carried over Heming's
Reviewed-by for both patches.

I checked that patch 1 applies before b4cc0016f8ea and to the Ubuntu
7.0.0-1021-gcp source.  I also built suballoc.o after each patch.

I tested v2 in x86-64 QEMU guests on mainline a79543c10b20 and with
a backport to Ubuntu 7.0.0-1021-gcp.  On each kernel, fsck.ocfs2
reported 1024 CLUSTER_ALLOC_BIT errors in each of three unpatched
runs and none in three patched runs.  A separate boundary test left
both unpatched file systems read-only with 1024 errors each.  Both
patched file systems stayed writable with no bitmap errors.  These
tests did not exercise descriptor reuse by stale work.

Changes in v4:
- Split the two checks and give each its own Fixes tag.

Changes in v3:
- Restore the reclaim comment and list discontiguous groups.
- Use git send-email to preserve the Fixes line.

Changes in v2:
- Skip discontiguous groups before queuing work as well as in the
  worker.

v3: https://lore.kernel.org/r/20261228142626.193626-1-mlatman@gmail.com

OpenAI Codex assisted with the code, testing and submission text.

Thanks,
Michael

Michael Latman (2):
  ocfs2: skip reclaim for discontiguous suballocator groups
  ocfs2: recheck group layout in the reclaim worker

 fs/ocfs2/suballoc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0
