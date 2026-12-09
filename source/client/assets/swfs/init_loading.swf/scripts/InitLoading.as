package
{
   import flash.display.MovieClip;
   import flash.events.TextEvent;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol27")]
   public class InitLoading extends MovieClip
   {
      
      public var _Tip:TextField;
      
      public var _star:MovieClip;
      
      public var _loadTxt:TextField;
      
      public var _maskLoadingBar:MovieClip;
      
      public var mc:MovieClip;
      
      public function InitLoading()
      {
         super();
         stop();
         this.render("Phải mất một thời gian dài để tải bản sao lần đầu tiên, hãy kiên nhẫn...",0);
         this._loadTxt.addEventListener(TextEvent.LINK,this.onLinkHandler);
      }
      
      private function onLinkHandler(event:TextEvent) : void
      {
         this.dispatchEvent(event);
      }
      
      public function set tip(value:String) : void
      {
         this._Tip.text = value;
      }
      
      public function render(loadText:String, percentage:int) : void
      {
         this._loadTxt.htmlText = loadText;
         this._maskLoadingBar.width = 463 * percentage / 100;
         this._star.x = this._maskLoadingBar.x + this._maskLoadingBar.width - 8;
      }
   }
}

