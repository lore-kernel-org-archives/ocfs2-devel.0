Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845844;
	b=GTGeSfAccE4Oc/GKd9a3mdCf1nnKnYacRJA1hb40GMd+6y5SrCswoGMmpUkYnePGTnfy
	 1o08hz/lTfqhaPgIN1l5YdZWbKH/Ax82eUN/vizzXAsDtAzLLRlLY2heHkNScD4Fbq5dD
	 jNuUbIdlWRrlGuDuhWZ80G5V4w+3/wbyWSv5UGltzm1FAK0VFJejsEoHeXgEvTAP07MMT
	 pRwLjIsfUtxTC4OTJfnPfXTVcfKSXFaU2gKhtuOcThjnwNPh9aPO6lgZT/CgOlCjRmIqP
	 QbyI0B/rk+q7C2O1v1AZUiHTxhbm4ieppnl6jKRZVWDqnlNUs4XWY/GUiMIF/bLm2NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DrybwucdlH3Ljf94I5Ba7VnNHFkHG4x4binLWUVXWuc=;
	b=wAxN6bQgQ3ExwIht5gMYQKswlutweTOOoWNMc6KHAizlBxrZiUsPj5NOe6xOnqhsmSCf
	 CPokZKd+sn8JWZVMkJG9ZKh588Ecvt/l3FCaP2i+R/T431dMxNnVcwuIQpct55b0q3PNq
	 2EjbJbW+c1q9E3R/3KK5cOZ5zUG2s31Daq+eVJy8exr/AQPEDEq+0szUyZuUF9uh3x3zV
	 9GGxnF6k/AadFEPyzJRMs8yGt6S2kSl4E4JFQNJ4B5VFeMR4jvBajtdA1/ymoymu6dgH7
	 RXxCpxTfUqfMEkc/iaT6P/ETtaQRN75VTcZoFzj39Nm/jdtcmLm8sIFeJJ+akKI1avw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aF5d8FKR;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C4A606A31D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 19:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aF5d8FKR
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d3563e50eso14629251cf.0
        for <ocfs2-devel@lists.linux.dev>; Wed, 09 Dec 2026 11:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796845843; x=1797450643; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrybwucdlH3Ljf94I5Ba7VnNHFkHG4x4binLWUVXWuc=;
        b=aF5d8FKRUCni5CZ+9z4GlyF8c7MluBSBeVwg8bc9qL32iSFdTJUctuLl73Cj8eCV6b
         RhCPZo7TvGWrz71BnwG3na2l8PgJJSmxqodWurDEvq1pQXK5cxLQrzGQlq14tV+GHWjF
         M6dgtxOrBwv870uImhi9XSuEVgR2TYKCg9zx3LSYuukx1U3IPh1NkhxZxV+kwSBD5eKJ
         Fyv+lIuVzTKzDi2Py0lm/ICmLG1y5wu4MshF4nTwGzF6Ld47AGXqp9v/lQ2nfEpAvOQF
         as7FoC+7rydADTgYLOtN9S1dVjwv+ptXLy/dBPnah4I4sjIpKDSeqBFcYWNI/U4rQx2+
         dTzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796845843; x=1797450643;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DrybwucdlH3Ljf94I5Ba7VnNHFkHG4x4binLWUVXWuc=;
        b=1PDSgODn78N+0X+RxW3jrRHMo/yTOfx4ZHgEszKybl1vkohAWaMuDdKZhLtEIGPoKK
         Sy12w+9I+wV5yKzAVuDHHc3CKbN1o6XUu7+KhxTn4EGmJump1unCuT8t3OafY8FZtfYa
         Mi9IyoXtnzA8IGulr9HEh9SiMeOyPwUbLVQ9CjkiVLWvDrL9tJurc9STThkeFbH+0oY1
         TN+qpOQ0XN7K1xoh6DL/pBAhoGZnCoA2HApAFVanJNq0spGto3EhY1PqfWGTFizp0b/O
         kqSneV4PDsE8AfWkyTCqq6AwFX6Z+KyuYFs7ezfD6cqUQWca1uOZlBnvgJ0jGIuxijA4
         O4GQ==
X-Forwarded-Encrypted: i=1; AL+hErFYD52ZD3wtWqQ5V9OF99sNpHF1XdaZ5s/ooAluU4Mc/ZhafOKyCVEiCzGXgt1EU3P0To/Pxkarl/6UCA==@lists.linux.dev
X-Gm-Message-State: APuU4Z836WLP8qQqq9pkiDJNwoh090DWYkrOgUNoWUd3HgzXOXLJ9RW4
	3DitNJUcYg7WJ7AYHsmZQytOgcDz6v++bV/5lvNvQW2TgHXyo0dKCQEn
X-Gm-Gg: AZFdTZcvwOJ6DTDJxFhnpHWjXA4GQfL1pBxk/Dl1wQCGNlAZ6mE5HjL0lyN7MLWZTrt
	I6GYdB8koYGSrgg3Hc+h9POxHTgJNul18HpiwVMEzHUZqSHbP9GtkPK5oUMK8qA2xVl/UYD5zS3
	pj8bbVJOPxl0sXJ5z+e+d94WOyX59frFwIuI4sKoipU6wHcAsxUetsa/MJ+gO1Ogy/x9Yb9Plha
	LNVw3as95wjpCNf/ecptCs77+aykusp5wKB4wMUblRudFb1hYNSELwXvVdq0qHpeYDKAUBswG21
	F79jtPEcRI8efENt9xHx2EVkQOWsTY3lMxYqweBYi0GhCs0bA+Dm63tyJDSWGh+1HgUnnlNJ0R7
	Qcec2MYxhrs531/93doEOXnbd1xLGgfea1G7V/uGuSrYIiiaXWaXQ+OdEQkvf3uiU5KJdfmW5t8
	0AeSy5mQdWrN2ssvy7w4Z9b7MGD5roFaq4q5SrS3+g6IgEqis/sXpUM2kwt8kCFp/1LocuGFZrX
	Kf6dDzqbWrCwd+GBvg9XsG/czLqZp4RaiCQ+qg02hOJi2N4/8bvGfQCcXXWfQEuI5Jbh4nBjr+4
	y0YBoQfiloPDZUnPMclm
X-Received: by 2002:a05:622a:4207:b0:536:93e0:4b46 with SMTP id d75a77b69052e-55e7da224f4mr56533751cf.25.1796845842790;
        Wed, 09 Dec 2026 11:50:42 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55e7c45c701sm29314161cf.17.2026.12.09.11.50.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:50:42 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Mark Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>,
 "Joseph Qi" <joseph.qi@linux.alibaba.com>
Cc: "Heming Zhao" <heming.zhao@suse.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, <ocfs2-devel@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH] ocfs2: check target superblock in ocfs2_reflink_ioctl()
Date: Wed, 09 Dec 2026 14:33:59 -0500
Message-ID: <20261209193359.c112a36fd1763c69@gmail.com>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocfs2_reflink_ioctl() resolves the user-supplied oldname and newname
paths and checks only that both reside on the same mount, without
verifying that they belong to the OCFS2 superblock of the ioctl file
descriptor. On an OCFS2 mount with refcount support enabled, passing
paths on another filesystem causes ocfs2_reflink() to interpret the
foreign superblock's s_fs_info as struct ocfs2_super, resulting in a
slab-out-of-bounds read in ocfs2_refcount_tree() (or further
type-confused superblock and inode access if the refcount feature bit
happens to be set). Reject cross-superblock paths with -EXDEV by
checking old_path.dentry->d_sb != inode->i_sb alongside the mount check.

Fixes: bd50873dc725 ("ocfs2: Add ioctl for reflink.")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested in a QEMU x86_64 KASAN VM on mainline b83b037f934e (v7.4-rc6+):
cross-filesystem OCFS2_IOC_REFLINK calls now fail cleanly with -EXDEV
with no KASAN report, while same-filesystem OCFS2 reflinks still succeed.
A minimal reproducer is available privately to maintainers on request.

 fs/ocfs2/refcounttree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6f..56aa222b8 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -4485,7 +4485,8 @@ int ocfs2_reflink_ioctl(struct inode *inode,
 	}
 
 	error = -EXDEV;
-	if (old_path.mnt != new_path.mnt) {
+	if (old_path.mnt != new_path.mnt ||
+	    old_path.dentry->d_sb != inode->i_sb) {
 		mlog_errno(error);
 		goto out_dput;
 	}
-- 
2.53.0
