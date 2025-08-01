<div class="mb-3">
    <label for="name" class="form-label">イベント名</label>
    <input type="text" name="name" id="name" class="form-control" value="{{ old('name', $event->name ?? '') }}" required>
</div>
<div class="mb-3">
    <label for="event_datetime" class="form-label">開催日時</label>
    <input type="datetime-local" name="event_datetime" id="event_datetime" class="form-control" value="{{ old('event_datetime', isset($event->event_datetime) ? \Carbon\Carbon::parse($event->event_datetime)->format('Y-m-d\TH:i') : '') }}">
</div>
<div class="mb-3">
    <label for="organizer" class="form-label">主催者</label>
    <input type="text" name="organizer" id="organizer" class="form-control" value="{{ old('organizer', $event->organizer ?? '') }}">
</div>
<div class="mb-3">
    <label for="location" class="form-label">開催場所</label>
    <input type="text" name="location" id="location" class="form-control" value="{{ old('location', $event->location ?? '') }}">
</div>
<div class="mb-3">
    <label for="event_start" class="form-label">開始日時</label>
    <input type="datetime-local" name="event_start" id="event_start" class="form-control" value="{{ old('event_start', isset($event->event_start) ? \Carbon\Carbon::parse($event->event_start)->format('Y-m-d\TH:i') : '') }}">
</div>
<div class="mb-3">
    <label for="event_end" class="form-label">終了日時</label>
    <input type="datetime-local" name="event_end" id="event_end" class="form-control" value="{{ old('event_end', isset($event->event_end) ? \Carbon\Carbon::parse($event->event_end)->format('Y-m-d\TH:i') : '') }}">
</div>
<div class="mb-3">
    <label for="detail" class="form-label">詳細</label>
    <textarea name="detail" id="detail" class="form-control">{{ old('detail', $event->detail ?? '') }}</textarea>
</div>
<div class="mb-3">
    <label for="memo" class="form-label">メモ</label>
    <textarea name="memo" id="memo" class="form-control">{{ old('memo', $event->memo ?? '') }}</textarea>
</div>
