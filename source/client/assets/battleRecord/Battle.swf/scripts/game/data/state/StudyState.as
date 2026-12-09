package game.data.state
{
   import game.data.BindableData;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class StudyState extends BindableData
   {
      
      private var _cdOverTime:int;
      
      private var _1453998480cd_status:String;
      
      public function StudyState()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_SCITECH_GETCDENDTIME;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         if(param1 == "err")
         {
            return;
         }
         this.cdOverTime = param1.cd_time;
         this.cd_status = param1.cd_status;
      }
      
      public function get cdOverTime() : int
      {
         this.isOver();
         return this._cdOverTime;
      }
      
      private function set _2038040254cdOverTime(param1:int) : void
      {
         var _loc2_:Date = TimeManager.setTimezoneOffset(param1 * 1000);
         this._cdOverTime = _loc2_.time / 1000;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat(["cdOverTime","cd_status"]);
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [];
      }
      
      private function isOver() : void
      {
         if(this._cdOverTime * 1000 - TimeManager.getInstance().getTime() <= 0)
         {
            this._cdOverTime = 0;
            this.cd_status = "F";
         }
      }
      
      public function isFreeze() : Boolean
      {
         this.isOver();
         return this.cd_status == "B";
      }
      
      [Bindable(event="propertyChange")]
      public function get cd_status() : String
      {
         return this._1453998480cd_status;
      }
      
      public function set cd_status(param1:String) : void
      {
         var _loc2_:Object = this._1453998480cd_status;
         if(_loc2_ !== param1)
         {
            this._1453998480cd_status = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cd_status",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set cdOverTime(param1:int) : void
      {
         var _loc2_:Object = this.cdOverTime;
         if(_loc2_ !== param1)
         {
            this._2038040254cdOverTime = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cdOverTime",_loc2_,param1));
            }
         }
      }
   }
}

