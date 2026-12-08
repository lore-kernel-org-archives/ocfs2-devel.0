Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716923;
	b=LGNi+uQDcltRVf8Vni9v+HLYpw8uUkRK8tSLqeSvH63ukDotHIsRbFSqbnwAGwgj+vj/
	 v2Is2ugeOfrkFMf1V9R2t0t3EFYbu4gkFbkKY0LJjoBCQu+fGADX2jDoBpfVib1lN+5mv
	 EVtkuS+r4upMo55OtXP18wvnwR9mEwT4nm9wWY8m+ETpFPO1vmAvLuEEJVPTdqBLKcPLA
	 GT5uZQlwt6j8ffiD+1mdRKp0578cnrU8x7sFO6HA93jO5EUZq68v2gXnwM2RfJMcckBIX
	 ZgDIaqNm+MUqtM8hk44FwQYA0zl2VEso6Gbl24HjJWwISVE5OHS6kYmWx016pJjBxPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4Rzhgf4+3scmWp4S38vyAdunA+yGgMasdvSqg1YvYzE=;
	b=5d3lAQwLhxWbnMPeUwcdSQhhM7DuNboJhvbIYuVkjmAmZX7vepU7NCkuiiYlUXxYPGtQ
	 Fb6VtWLWUGItYMo2TfAa7dyTKnmJcMFaF8Bh6XXFm5MGvnewdEJvVIjcRKEvwz/5YoPQG
	 tZVZNPhq2mL+iSGtV9ileoFJaPwzOE4tWcrr6B1sclT+Y62m1z7TPtd0d/AFu9LkJHCL7
	 /ebt4na2a6qJhlkHZbpji58JObzNqHirptgJA0n7loP85vicjn8FQPPzan6SLYQeiuDZT
	 zsMNZ4pMLgvtpGXYDBk7Ju08Sgi6DDHbedNC66BrBY+Z9aTp4npQ+TGEnjUofj6KiWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQ57bEIG;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99230606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 08:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99230606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQ57bEIG
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso373366b3a.1
        for <ocfs2-devel@lists.linux.dev>; Tue, 08 Dec 2026 00:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716922; x=1797321722; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4Rzhgf4+3scmWp4S38vyAdunA+yGgMasdvSqg1YvYzE=;
        b=iQ57bEIGI92Y0G+FKT7fYwFaALlrzKSWqvDxdcrUoO64mOoQUNh9V03GgQIFS2LCvc
         hgQLmCk5meyXMddhPn7URdkUUsBAcHymYag+TTmCi5fIPX5KdqgTqPNj8Q36TsizwyOS
         J4d94BByGxYyhi6fOL04AwbrdtjKGez2D9g4KfvYT1xDtC0IGjcL7XNvTSXVf+VWBdjd
         /fQY9Yh/K8qhqJJnewXgn7yzZagn3F2v5svuU7NvfqV/JCW6zVUmGErwkJA5i1vNtFk5
         Gc7mj9xor+wbShFmhaGkKW7moTef9XD4sYXhTQ7I+L4I1uL0vR+OBF327j4HsvV9s+jr
         JEjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716922; x=1797321722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Rzhgf4+3scmWp4S38vyAdunA+yGgMasdvSqg1YvYzE=;
        b=ktvvDxcOpbenrXchqw+GuRwzmwlfhUYkJ+MDDxj/85WTxPJ3IYYBOG6/7/A5rEeoIR
         j02FE8yBV0SQBkezJf00kgsRXbTykcrD4TnkCu+Udm/PA7HQLnL0h3nC3BeXp3WnL1Qu
         3DEo7Bi4RxcVFdWsVK6GWqpcayrUFqBC0nvFLabLB/63EGFf/QtoD7pi+WSkx1N+E0xQ
         ZXrdBwdXIUmjmgqPDB7fkTvV02YRDmrLQad0quKKeKQGpxexkWh/eq+9Br9gzitpzWk3
         PABTmOFx+BLwd9Ht8Rwh0vd/bvOFOwzBWsxa1dRRpw62YcR0iOdKDs3rjwscOXT5bsLH
         v5Pw==
X-Gm-Message-State: AB4q+uEnHs1pA/+PTmtF/vK1aHJXii3Ew7PDYxEUssxZoHjUK3z/2uJr
	5AL48QIJP1C0MeYR02YJfAWEcaty/8dLm6Ndtv5V3JekZXv1BeST/wsG
X-Gm-Gg: AZFdTZemQXx7C8JPo6AJ+1iusWHkjAOrADhgjCiF6QMOwU9Pv4OtebfUDgcRxVkuVQ/
	HuoTap9VLQzC0ALx1BtQzPHjGNBS/lLJ1sT4HKy3IQciMX102QU43ZGDWcarXAzxnBe87A5zv9Y
	RKzbAJ06RXWh94LHE9VJGh3znpCIHWLQo/xwEH3XTYJRnVtKEjIZWcd45Z3xsiB8T6jRydkyr+2
	GkExpSdVpt0ermumU58hX1v8gi1Vt/EFIpQaEkJgk9iERWzFIeuGeJOR0nJojk2E7FDnoEMpNZh
	MAWTiWvmbqVJAzlQRY9zAKmc8uRmGa8OaKCJoxaxhpBrebce8BYfMD/WUKMbLrV5XZt45YfKWaC
	4A+XMjV5yIsp8/mmzPMKFvazTJHBm+RFFv2DNQid4QK9uh1NK0uDKzMeBCqiX7Pn7yXrr2z9JdQ
	CYXNdbhxKdgN2vdl8PTPz7x0lpYZlnWMRaD9rcX/dxwIbdGkWNW0ZBe1tsT5JHT2NicgMvoyZgO
	2sWMiD6t+TX/Q3MZpNqaQy91twIX80OjS/wwANLfrruBsFuCzbM2dXae7PSp2Lssp8Z+ZL1nhWi
	TVPVjOu7c00CItfEQAxdZFAN+g049QCJiZoLoj8xgD4BXy9UjlnBbw==
X-Received: by 2002:a17:90b:2f08:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b84bd39b69mr1099541a91.16.1796716921706;
        Tue, 08 Dec 2026 00:02:01 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm63966805ad.66.2026.12.08.00.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:02:01 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: ocfs2-devel@lists.linux.dev,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	linux-mm@kvack.org,
	syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
Subject: Re: [PATCH] ocfs2: destroy the jbd2 journal outside journal_shutdown_sem
Date: Tue,  8 Dec 2026 16:01:43 +0800
Message-ID: <20261208080143.10791-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <415631f6-e3d0-4ed2-baa5-5a6a96781157@linux.alibaba.com>
References: <20261204045133.110057-1-yusq77@gmail.com> <415631f6-e3d0-4ed2-baa5-5a6a96781157@linux.alibaba.com>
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
Content-Transfer-Encoding: 8bit

Hi Joseph,

Thanks for the pointer. I looked at the other thread and agree this is
already fixed there, so please drop my patch.

(Franklin-Qi was my GitHub nickname; Signed-off-by going forward uses
my real name, Shuoqi Yu.)

Thanks,
Shuoqi Yu
