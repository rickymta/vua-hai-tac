package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol15")]
   public class PanelLoading extends MovieClip
   {
      
      public var _LoadingText:TextField;
      
      public var _LoadingProgressBar:MovieClip;
      
      public var _LoadingProgress:TextField;
      
      public var _star:MovieClip;
      
      public var _paneLoadingMask:MovieClip;
      
      public function PanelLoading()
      {
         super();
         this.setLoadingProgress(10,"Đang tải thông tin..");
      }
      
      public function setLoadingProgress(percentage:int, text:String) : void
      {
         if(percentage > 100)
         {
            percentage = 100;
         }
         this._LoadingText.text = text;
         this._LoadingProgress.text = percentage.toString() + "%";
         this._paneLoadingMask.width = 341 * (percentage / 100);
         this._star.x = this._paneLoadingMask.width + this._paneLoadingMask.x - 10;
      }
   }
}

