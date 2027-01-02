Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906547;
	b=WlJOcsqnr2Fofoebu6mv74npfTHXjUeIa9plIwLi2437fJgJXF1c6z2TaSoUDspwpQ9Y
	 0Fs0+L6xLYYllSa7jWuwx2bS8/To9MKUspE2y47Mbx/A0p69Rfk9SpS0+i1Q5c7zNGGWl
	 eGrF4A5F1RwKl1MX13HbtkPDQDC+uRnqGMxtRVy72ATXtTPnB0ioMHnnwzVCJBumjQeHO
	 C0Bx4uViRqVJA7978xWacLcwgPD0bEujy1351FSW/AzyQxAUJQgz3l14t0HhbGXVf3N70
	 Xe+uC1zKT+vAOATQjx2vpA6pjbhrl3lvxhBqJWuV4PJDwl6DkY/PwQPco6O0Yuh9wEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906547;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=y4wRoFJMgc4jt5OQuzrc3lsHczfrlzGYb3W3axIOqhA=;
	b=3Gg+G6qG+l0cwqHJPW5NW4ACfymU5Ckn6qS7WmZ1YznMOevrrpi42S7NRvW4sRVtY6LN
	 KPLmkJHPem2LuuEJglaFCvATO1VfLBrmBbBND4nc01B/AtS2QkyOVqpKayEH7ydC5LY5/
	 HtfhWx38mo1Z7bqumqdkY48s0Ipnm6w3LfHPhcBCZTdfywr9yXX6bmAJnCZqCjKK09Dhj
	 x5T1maQO1zbGmzFQPcJwQQGRATRThn7nbxXljsq2VRlisD1KNvl4NMSyeh0K58aBFWHfn
	 0KSAU7HgWQ3zZo7msT0zmqFohgLjA//7cqR4OM4xgI6W4GD+cvlgvIl2gewmPT3kqNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MCcMPKs2;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F6B606A683
	for <ocfs2-devel@lists.linux.dev>; Sat,  2 Jan 2027 16:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F6B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MCcMPKs2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=y4wRoFJMgc4jt5OQuzrc3lsHczfrlzGYb3W3axIOqhA=;
	b=MCcMPKs2L1XwRimizZOBRzEgUTeo97k7vWsio3WnKRlUK+WROqGxzpI2eSQWJZ
	z9iM0IuIm4AHeaXqD0iJU5pZBAxfkzN/f5R541sMrzpZAEvotiqKhDVg9IDBqcUO
	pHyyeJig9lJlV2x8F8XXBM1xSvBWan6lH9uOytWM8TxAs=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wA3_MuNIjlrPLMfSw--.33307S2;
	Sun, 03 Jan 2027 00:15:10 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: joseph.qi@linux.alibaba.com,
	mark@fasheh.com,
	jlbec@evilplan.org
Cc: heming.zhao@suse.com,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH] ocfs2: return an error for invalid migration flags
Date: Sat,  2 Jan 2027 16:15:09 +0000
Message-Id: <20261231052805.7bd8d6ebaebe4cf2@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <7d8e253e-6ff0-4306-b783-ad6077e7ae3d@linux.alibaba.com>
References: <20261224234545.2358155-1-shawnq1@163.com> <7d8e253e-6ff0-4306-b783-ad6077e7ae3d@linux.alibaba.com>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wA3_MuNIjlrPLMfSw--.33307S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU59NVDUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzw7U4ms5Io6GqgAA3l

You are right. I have not shown how a malformed migration message can be
constructed through the normal DLM/o2net receive path. The test calls
dlm_mig_lockres_handler() directly, so it demonstrates the handler's response
to a synthetic message only; it does not establish that a peer can send such
a message or that the invalid flag state can arise in normal operation.

I therefore withdraw the report and patch. I should not have described the
synthetic handler test as evidence of a remotely reachable cluster denial of
service.

Thanks,
Shawn

