package train.map
{
   import game.manager.UrlManager;
   
   public class EffectData
   {
      
      private var _imgid:int;
      
      public var seatType:int;
      
      public var url:String;
      
      public function EffectData()
      {
         super();
      }
      
      public function set imgid(param1:int) : void
      {
         this._imgid = param1;
         this.url = UrlManager.getEffectUrl(param1);
      }
   }
}

