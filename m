Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663958;
	b=C4bZU/FJGQ14bldD4roU8D8YkIjvPaCuYwxqswtuiI4rzWtG7DB/Oe1ZLoDy64QEBh9a
	 tdN8s1jtF4OBGMBtRfyRjGMX3XbscCTjmaT1JpPhRaYt8JmGyEWnimKoKMXR8Z19AC1qo
	 wsNl+PJkU57BqRFbKmmbaY13NQrMJcGoMmDWdovp1KbqUOBlEB2LdePPjo/Od32m2qZHV
	 xsjgHfnebzZ3F3kZhUbbhnoCTE8YViFZkqU7mD1tn7utM/ENk9CleSw2ImOIrXTrKbNzW
	 3CX11qFxgO+sj8l6QhSqyVo5lqoHVIRzs8c2pIyI2cuwcBons4LPW5c7OHQ0hTzOnKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RhzzHEyn4lBwp/jcZMhPoNvNe2NXfvp7Jqq2OX3xZiM=;
	b=ESAiQTVmb9+T4iUGJV5eS2NHSKCrpMBngnB6W8zUPemMCRIh0d4c7yHbiVHBvlMPRLgb
	 M0ww9wXb1wPKHQ1pKrBGkmhJSly4J1h9gl9rB2WyYivFdvlHx5pHluYnUYz6Qu6Xl6d4o
	 AYCXVX5ZjCdMcLaX627lKuLgANIqBDzgcGUJUNdudYuQH5Ef5DTqGYc7drQvudrxdxizG
	 zCR3jzPZgTrJJCWlOo9VClvpg8iYlyuTIG4GVzhwEVNS8qoS6PWUVDVarT6AROmqZxA2Z
	 pSNKa9QiS8grxgzLttClA57nIIIbl/tLwmYp5Lzx4ODU1OW5o27gT6q36ihrFT8qe2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxyVD+8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4713E606A31F
	for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 20:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxyVD+8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93FD1F000DA;
	Wed, 30 Dec 2026 20:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663958;
	bh=RhzzHEyn4lBwp/jcZMhPoNvNe2NXfvp7Jqq2OX3xZiM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kxyVD+8mD9biq/xVRt2ZW9m0WzJOQgnbvRy6ujy0iodzV8cV1Aa04w9dQ82SQzSOc
	 NUD35DSYwnJpIasUfU/v0fhKtq1AJHLa72MfypmgO0db5M/8E9L1e4uNxX5PLxxbkn
	 Yk46k9BxUrk0+XjPYnwIb+6qK41zEBFcVwp1vhpcc7dSij9ZKZhXU9QB6oEt+9dZ30
	 gTiGG/hZg8KTHmJG/6QUxckL8LF17PYh8I8SXyyg/eykmB1SFNRR7r/3q5BrHA6Z+x
	 YVGqq7p1Xtb/hPqxZ9/vNExiDuEw7rP3lXs8UiznbvrqLpbp6X4pEKTKXRbbfcRTfv
	 bV2G1TAwBxGtw==
Message-ID: <sashiko-outbox-293304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2/dlm: don't BUG() on a lock without an LVB in a
 migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261230204332.4149380-1-sashal@kernel.org>
References: <20261230204332.4149380-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 20:52:37 +0000

> A node that leaves an o2dlm domain, as ocfs2 does on unmount, can hit
> the BUG() in dlm_prepare_lvb_for_migration() ("Mismatched lvb"). If it
> stays up, the lock resource stays in the migrating state, and tasks on
> other nodes can hang waiting for their locks on it.
>=20
> A node that becomes master through recovery or migration rebuilds the
> locks of the other nodes in dlm_process_recovery_data(). It saves the LVB
> that came with them in the lock resource but, unless the holder was
> writing it, not in the rebuilt locks. A PR lock that it grants later gets
> the LVB from the lock resource. If a rebuilt PR lock then waits for EX on
> the converting list and the master leaves, the migration looks at the
> granted lock with the LVB first, and then at the rebuilt one without.
> Removing a dlmfs directory in that state gives
>=20
>  kernel BUG at fs/ocfs2/dlm/dlmrecovery.c:1200!
> [ ... ]
> Found while analysing a report from slockdep, a static lock-order checker.
>=20
> Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230204332.4149=
380-1-sashal@kernel.org?part=3D1
