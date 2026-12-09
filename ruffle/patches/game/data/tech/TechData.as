package game.data.tech
{
   import flash.events.Event;
   import game.data.BindableData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.XmlManager;
   import game.net.NetConst;
   
   public class TechData extends BindableData
   {
      
      public static var event:String = "TechUpdateEvent";
      
      public var dic:Object = {};
      
      private var m:UpdateData;
      
      public function TechData()
      {
         super();
         this.m = new UpdateData();
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [OpenSwitchEnum.step12];
      }
      
      public function update() : void
      {
         this._available = false;
         this.m.update();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_SCITECH_GETALLSCITECHLV;
      }
      
      // Ruffle patch: getIncvalue() ran the E4X filter sci_techConf.elements().(@addatrid == type)
      // for every call (dozens per hero when stats are computed). Same node list, same order,
      // from an index built once.
      private static var _byType:Object;

      private static var _byTypeOf:XML;

      private static function techNodesByType(param1:int) : Array
      {
         var node:XML = null;
         var n:Number = NaN;
         var key:String = null;
         if(_byType == null || _byTypeOf != XmlManager.sci_techConf)
         {
            _byType = {};
            _byTypeOf = XmlManager.sci_techConf;
            for each(node in XmlManager.sci_techConf.elements())
            {
               if(node.@addatrid.length() > 0)
               {
                  n = Number(String(node.@addatrid));
                  if(!isNaN(n))
                  {
                     key = String(n);
                     if(!_byType.hasOwnProperty(key))
                     {
                        _byType[key] = [];
                     }
                     _byType[key].push(node);
                  }
               }
            }
         }
         key = String(Number(param1));
         return _byType.hasOwnProperty(key) ? _byType[key] : [];
      }

      public function getIncvalue(param1:int) : Number
      {
         var result:Number = NaN;
         var xmlList:Array = null;
         var value:XML = null;
         var type:int = param1;
         result = 0;
         xmlList = techNodesByType(type);
         for each(value in xmlList)
         {
            if(this.dic[value.@id])
            {
               result += int(this.dic[value.@id].lv) * int(value.@addition);
            }
         }
         return result;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:Object = null;
         this.dic = new Object();
         for each(_loc2_ in param1)
         {
            this.dic[_loc2_.id] = _loc2_;
         }
         this.dispatchEvent(new Event(event));
      }
   }
}

