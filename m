Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786007;
	b=rmtrtzGnmlGwzkAGbKE3v4Wc67A+eZ1C9rkHtU3NR4G66Daw+ZDeGxoF//c4pcPGaWLl
	 iorXNcTF1JR4zQlyD2Buv7vaxrlLXbEOny1paG65UGaUXU4A93T0jT/iiO/B0RY92y8x9
	 RfEKLVgQKWbztmhuNTjoXtNe7Y/tN+vTHIMVL5rcdUg71zNlDXGqvQR699o8snkMdQgSm
	 Px4aa8OcJL2oQzrkfZt9VDPggBLiFff9hz05Rhv1yo0flabGTo4XPjx6LuYUdZo9M/68X
	 XrYEHOFip5MdPckLhivBQFOSEkrkh2J+F3MHARkqDdnS0rrWAP9ZHTTu3x8FzW8LviA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nRxsoD5YjhJnmimS+nI3KrLWYhN6o+YfHsQQqexFgZg=;
	b=HXk1PJ8E47Lxq1H+yj8tAuNwpj/e7SNqKz7qPqMRsul79h99U9wzFsVNXhLQk+F156wc
	 A/N54lsItfa9NQRthxTsK4kXJrxqE5Bs5io+aZ5ji/ORmofgjZyq9FuLnIrV/xuWkwxP6
	 Onn8hvPSOThnDrmNmNVmr1bREh1FJkkZqKqGCZVahqvnZMmCBFFN8sKKvnBI+s+nQ+Yx1
	 GY2iXsZspnsPnIeJTtGUK1J4dqT3LhfZUCM7i0i4jx5CmU57u+fJ2Al0guAy84YAe1aKs
	 tFfyG5nZN96/4ZrSqdK01vc3vMeL6MP8SsAV1kjINIvLZFEYOSqN5oxN1VU2ygsMhbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvQuD8a5;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87488606A31A
	for <ocfs2-devel@lists.linux.dev>; Sun, 20 Dec 2026 17:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87488606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvQuD8a5
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6df5e315bd1so3312773eaf.2
        for <ocfs2-devel@lists.linux.dev>; Sun, 20 Dec 2026 09:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786006; x=1798390806; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nRxsoD5YjhJnmimS+nI3KrLWYhN6o+YfHsQQqexFgZg=;
        b=zvQuD8a5AmB+t1QpVNRUZcfA5ibHsTAsO+LtrNONNIu+xmtxq3WwaG/XNOZV4gzuN9
         Xc0f9HyWIKjwk+fWz1+GeLYDm54xs0Vq7LHekzFbtPjf5idz+izjNnLdUTVj9iyjOp4p
         uUyRUqEDDztd9QSu5+lWLbcxWDVbJdtrQaA6XFJiHKVjGhQRJakWwQO05tY2vuZZ2AAR
         +ZMT6pQquTG0c0nxsX30tp6vPpO7abBKTbtwfK1VLhdofuR8JoZKwt9VZ1W+MMYkLO9z
         aglMkCBpG8hkeBbep/rS02HEiZUJUoioJz2bbracKGawQuSgZdacocqV1EASS0IJOSte
         DVvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786006; x=1798390806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRxsoD5YjhJnmimS+nI3KrLWYhN6o+YfHsQQqexFgZg=;
        b=SCV8Wm4XJ7+8oO5CiQLOEywoAQT/PlHUa+xPy6jp54lI2M/4dV4k8RH6gwQjngeI9F
         eeCZGPCCFKTT5Bc53AabHR7VdD57MNSldw2ywRKDRlkUPvhVXQbgQdKOvYemAoGhw0xM
         2idPNg/QKBjNGwDWSrp48wvdeOM2FOGQc03OcuX3i6jtI6FEvy7Yym79y7OvOfu2p7E/
         ozGbEqo67nNbRns6rtf5iVBCOzmt0OVJ7TicySnb28t0Eo81uy1kfFJ/aRQorIji8Pi9
         qSiYbjvPbAyKlziRX713o9s6BuuazZj/duHmWbDqNX2nRcgnDBLU1XtvYkZ53yujn21B
         yKdg==
X-Forwarded-Encrypted: i=1; AL+hErEIzH6cs3MyJ6aozWYQBALQB/c70rPnot/ClZUHtk4DoViYzh2e8kJPI6MUKKVH7u8NhnixebFRvSbgbQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFUroNbnJhZogwM/gGql8hHgle5nSANxhyICQIlk/KNyu9y2vHC
	JcUQ4rmDJ6qdHxd9g2WSnnc1ZfipyX/1t78foK8E8Yo8lnUq0unyzYZB
X-Gm-Gg: AZFdTZf4lVPg+LnrsRrjeQiwnNxKsE7JhiasmNSw8r2IA37DnHJ8Z6K5LkuZFFuQ57Z
	Jp9tshPFT+Akpdz/KA8ytQ7jL7ylvC8vfwz35xVn/wLPFHu1ymDfYqI59H1I2wxCtABcUfJbnKS
	EGIpvZkQcXrfx9hcZ0CtfxKh2bgzU/67qhAO4tK+xlOOVMAMxjKaqbxUoPpDMY8Wg5j3yGBCm2y
	gFqG2y5X7NYeZROqqpekYHn+DaQJmIbLqBoqI9mP6QiXPDREol4WRnx7nEE8AeRYKpg0FIGqjlZ
	E+ncKi6IpKauGym1UoCJd5VZsrIztQI/M3TAOKsfiag1r9vbfySGF15MQnODERhqyq7ShHryjHP
	R3AT9Zn8TydKjJSzue/+sNNye46wYxIBjGb1cFxz91kfOY1IiwXqxK9iI/MlDFt4JNT1/3uxSBQ
	Ez2YBFIUtsZGGWHkxRGrc2NM6BnHUjg3TeS2Ft7RMtMp6D+1Lo81WfxwbL3hkIwK3w2c3xzjzf+
	BHQEGjjYcgY3rVWgmP0Zs5cNdBufJU32/AEeN3PyYdVWt60U8wTtyw5d80VkRZExPBwWelCFwh0
	7Bf19pAuhgufplpjCAbSGsZgTgEG7HWAyE2aKiodiTgycFzXoiCD/8r6HZN0+mracNPzU1Z1vRk
	dIUo5P3lAbKhDQRH7o2Fxlfos1kqMSPsRSQC3N6M=
X-Received: by 2002:a05:6820:2004:b0:71a:f583:67e2 with SMTP id 006d021491bc7-72ec6f0f0fdmr3083336eaf.18.1797786006390;
        Sun, 20 Dec 2026 09:00:06 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73248da9b32sm1642581eaf.9.2026.12.20.09.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:05 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Jan Kara <jack@suse.com>,
	Junxiao Bi <junxiao.bi@oracle.com>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ocfs2: fix unlock of unheld dir lock in ocfs2_symlink() error path
Date: Sun, 20 Dec 2026 16:59:59 +0000
Message-ID: <20261220165959.3834244-1-bailuyao1997@gmail.com>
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

When dquot_initialize(dir) fails, ocfs2_symlink() jumps to bail. The
bail path always calls ocfs2_inode_unlock(dir, 1), but the parent
directory cluster lock is only taken later with ocfs2_inode_lock().

On a cluster mount this drops an EX holder that was never taken: it
hits BUG_ON(!lockres->l_ex_holders) in ocfs2_dec_holders(), or, if
another task holds the lock, steals its holder count.

Return the error directly, as ocfs2_mknod(), ocfs2_link() and
ocfs2_unlink() do for the same failure, and as ocfs2_symlink() itself
does when taking the lock fails.

This was found with an experimental script that looks for error gotos
whose cleanup chain releases something the function has not acquired
yet. We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

The bug was then reproduced in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c: an ocfs2 volume with usrquota and grpquota on
a one-node o2cb cluster, and symlink(2) in a directory whose owner has
no quota structure in memory yet, with the allocation in
dquot_initialize() made to fail by fault injection (fail-nth):

  (p43_symlink,514,1):ocfs2_symlink:1846 ERROR: status = -12
  kernel BUG at fs/ocfs2/dlmglue.c:857!
  RIP: 0010:__ocfs2_cluster_unlock+0x108/0x110 [ocfs2]
  Call Trace:
   ocfs2_symlink+0x174/0x1910 [ocfs2]
   vfs_symlink+0x86/0x180

With this patch the same test gets -ENOMEM from symlink(2) each time
the allocation fails there, and the kernel keeps running.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 9c89fe0af826 ("ocfs2: Handle error from dquot_initialize()")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 fs/ocfs2/namei.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test program and guest setup used for the reproduction above are not
part of this patch; I can send them if that is useful.

diff --git a/fs/ocfs2/namei.c b/fs/ocfs2/namei.c
index d8759605786c..a2f3a6a40f60 100644
--- a/fs/ocfs2/namei.c
+++ b/fs/ocfs2/namei.c
@@ -1844,7 +1844,7 @@ static int ocfs2_symlink(const struct mnt_idmap *idmap,
 	status = dquot_initialize(dir);
 	if (status) {
 		mlog_errno(status);
-		goto bail;
+		return status;
 	}
 
 	sb = dir->i_sb;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

