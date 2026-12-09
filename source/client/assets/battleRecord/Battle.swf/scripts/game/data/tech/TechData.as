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
      
      public function getIncvalue(param1:int) : Number
      {
         var result:Number = NaN;
         var xmlList:XMLList = null;
         var value:XML = null;
         var type:int = param1;
         result = 0;
         xmlList = XmlManager.sci_techConf.elements().(@addatrid == type);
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

