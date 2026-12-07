Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620507;
	b=HCvSjkKAznjB9fJLObynpWoO8BW96W9+L8zPa6/vLgCo+Xuy4UOFEnmoBVcQKBnKDMZb
	 dRhCcTMKHKzZacCIUzOXmytT3OPkVI49rvEEP9wXKLv1fnGNP9NaTAspX6uDGV3VETUCB
	 slNuxkX3dL3RBbjZD2QuRO5kGAD35lHj6bqPGwQWr1RV65ugkDST9/SZMCUemdL+ucvRl
	 vDJxp1fhlYcCENc8ggT0v4TIWjlaD+7izbkCn+8aDLaQc+xggomlv+ldn4Q/rUC+O6jLj
	 NHqquCi4ada0lo1ZYIF6J1WLnxU3hKt4sQxKD3KtTXQG+XPRuPq31lMFA/jhwuVD+yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXcKY2cZ41+q1H2htt1qlntM4AkeA/nKfEYXxtE+aLA=;
	b=jrbvL4I3t//VJQ8hzlNRXBhBx2RtIxN0GUN0GsTwAQqwlU67BDU/c7qxwoJH5tA5W5Hu
	 P/uYkvc7qUUIjL4EDcJUZXK5mhgg8rPzAmv2wlQzhLuavYytfKdueYt74LVxglSb0atGX
	 lRqxWlJFfWWy/LMY5R5RonxoMDXMEOuopN9B+ovy4WaER8zAhU4mbmoR5qytIZgGufmlX
	 X1ZVkxhXsxtGWkFIbpUsBdGtcGE48tNDA7X1xD64e8epMRFNi8DsoaqH2Ueli6/1yWszx
	 oFTTFJio0POneZLbu4IwO+VUBYgtCeFAXxF2JCNNukL3k0pLfP/bUkhK//WCYAuYl+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=apxIeirp;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E10606A33A
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 05:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E10606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=apxIeirp
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5981c4834so25298877b3.2
        for <ocfs2-devel@lists.linux.dev>; Sun, 06 Dec 2026 21:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796620506; x=1797225306; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXcKY2cZ41+q1H2htt1qlntM4AkeA/nKfEYXxtE+aLA=;
        b=apxIeirpSgzUYHEeFVdUDZ4QNnKZn0biQoDLnZMte7QN0LvgcinmKDx+lUWAfe2ci/
         N2L8DJ727erw72O9NJkCN+9uL842if0VogHJ70NAKKOdJVM2FnNdBXLZgiai0gSEr4FA
         prEHYxO1kDHPIaW5AgsEONqoYohmmhWm78md4JJCCN5CxXwP0FTD6cjeGgpRmt4sQlbj
         4VvcE9EL99Dt2EL3I1G7/2gzAPegSCnt4wcxz2HoQGEVKPLWp8Gs3EU+iZsqpAClrvtE
         TAvQJZnCLunJky9ZOp/mXfghV5dvb4HeuQYToQCRiThZqOEoeo54J/3eUlRVi4YjPzKx
         ZS4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620506; x=1797225306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXcKY2cZ41+q1H2htt1qlntM4AkeA/nKfEYXxtE+aLA=;
        b=z9qoXhRjXyhVzqFZrov7QhGoMnBSrA7BLBZUDofixwczaM+UoIEnvYQYSuFFXlsOoX
         Ded4XuSsxNcD+9IJbPijpUvtA5K+gC8K3aqLikKzdsvQ8k8xoA59cD5pD9z/shAjr+tV
         FZFi21y9LsGAwsyrAtlpJdX8A65Ea7hCdgst3s9NPdIfgNhX23/iZ+3VbFPmyOeUiQdu
         YMrL6fAYKy3csvM8LZA1ul/Wzv6GYoaVxNeFmbvprdE1u7td4/6XNkGTK3jzVr6nMypv
         mvaiIqVavqT8j4orPq17hy7KTiPyqYcliN2HoCDU1R5IT5HC+EKVDXxRm9I4vuGWVIoa
         t3TQ==
X-Forwarded-Encrypted: i=1; AL+hErFeV4JyahOaXBW2COcj2iZ1TnfrSfiBLmSTUKOAvnIdw4xSQri7vDCPr9ZZP9M3qGiC4gZsELGXJU+Yag==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXf0Jtxv+55bRTzt8beZyFH0swqUKjrQLFvIA+Mciy6qBKozK+
	e/eipWbC7lRb1SB0kTz+3d8Dcfn0c7SK8xctVRfTNfhQsS4+SsvwmTrsuNambmnpRQ==
X-Gm-Gg: AZFdTZciTy03dVGelyQ6qirTMqxsu596JoC8YZo3lbZXgCrPt6JVsy2bHclvWuPXiU9
	X2LusssSoUzSFCXnqFa9lFE1q5gbrwIZmJMhSwrdTKoNv1i6JiC2QwbHE8ta64iGoGBj77KyKA/
	QC1c5oi3etO0w/4y0dJjFYHMvCWEIpq1JSFcsW6KivbmgiXaCqIPBRXnIY76GkiN5TCrMkyyIFh
	6dYnY/LKCnIY/e3M4VZw2srUcetrEQlzacbLB09HNtXVwf2k64Krm/8R+kNpj6E4MkkB4Zg29wF
	ZGYV3gf4erdlYQfCAKHZib7X0YbNwNJnZZsnFltKI9DnenUWuW4oL51bhzggA/7Cpmlad0K+qnj
	erSNL/yuvLSgHxNvt7zinqhrQBVte3+IyThxd1F01nsGYFDt3atJN9KhPWxLUWABEG7/+s3FqPi
	zujPnphhV3gZHzADlL0d/CEWc/wIi0osDLi1xD3GjIb/h+np8TrzxJ20QqFM8nd6+y5BRUfxLtz
	LlWQjaZ6xN+uyG0zRIgX5PxPHCRh8ODlC8t3oca7PFMBEP0djeA+Uc1GjP+ZK9moxRR/scET7Zk
	XvayVqiQf359/LuwJLu/2rWglS1vh4/183dzUEBjh3IGAabSQvJn
X-Received: by 2002:a05:690c:61ca:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b660637f8cmr46375077b3.13.1796620506441;
        Sun, 06 Dec 2026 21:15:06 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm41218937b3.1.2026.12.06.21.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:15:06 -0800 (PST)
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
Subject: [PATCH] ocfs2: do not reject an inline punch that ends past the inline area
Date: Mon,  7 Dec 2026 00:15:00 -0500
Message-ID: <20261207051500.949104-1-hengyul@cs.unc.edu>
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

This patch limits the range to i_size and returns early when nothing is
left. Both ends then fit in the unsigned int arguments of
ocfs2_truncate_inline(), so the syzbot issue stays fixed. i_size of an
inline inode is already checked against id_count when the inode is read.

Fixes: bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
 fs/ocfs2/file.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 82c88fa8e98f..08f701b3f34f 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -1824,16 +1824,15 @@ int ocfs2_remove_inode_range(struct inode *inode,
 		return 0;
 
 	if (OCFS2_I(inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL) {
-		int id_count = ocfs2_max_inline_data_with_xattr(inode->i_sb, di);
+		u64 byte_end = min_t(u64, byte_start + byte_len,
+				     i_size_read(inode));
 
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

