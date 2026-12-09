package game.xmlParsers.talksEvent
{
   public class TalkEvent
   {
      
      private static var instance:TalkEvent;
      
      private static var _xml:XML;
      
      private var _protoData:XML;
      
      public function TalkEvent(param1:Singlton)
      {
         super();
         if(!param1)
         {
            throw new Error("不能实例化TalkEvent类，请使用getTalkEvent方法得到TalkEvent类的实例");
         }
      }
      
      internal static function getTalkEvent(param1:int) : TalkEvent
      {
         var protoData:XML = null;
         var talkEventID:int = param1;
         protoData = _xml.talks_event.(@id == talkEventID)[0];
         if(!protoData)
         {
            throw new Error("错误的会谈事件id：" + talkEventID);
         }
         instance = instance || new TalkEvent(new Singlton());
         instance._protoData = protoData;
         return instance;
      }
      
      internal static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public function get eventName() : String
      {
         return this._protoData.@t_name.toString();
      }
      
      public function get detail() : String
      {
         return this._protoData.@detail.toString();
      }
      
      public function get ico() : String
      {
         return this._protoData.@ico;
      }
      
      public function get awards() : Array
      {
         Award.instance.clearAll();
         Award.instance.belly = this._protoData.@belly;
         Award.instance.experience = this._protoData.@experience;
         Award.instance.fatigue = this._protoData.@fatigue;
         Award.instance.prestige = this._protoData.@prestige;
         Award.instance.success = this._protoData.@success;
         Award.instance.itemId = this._protoData.@item_id;
         Award.instance.itemNum = this._protoData.@itemNum;
         Award.instance.heroId = this._protoData.@hero_id;
         Award.instance.gold = this._protoData.@gold;
         return Award.instance.getExistAwardItems();
      }
   }
}

class Singlton
{
   
   public function Singlton()
   {
      super();
   }
}
