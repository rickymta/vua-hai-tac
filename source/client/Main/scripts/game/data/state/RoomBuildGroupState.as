package game.data.state
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import game.data.BindableData;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   
   public class RoomBuildGroupState extends BindableData
   {
      
      private var buildingList:Array;
      
      private var _1681223522changeBuild:Array;
      
      public function RoomBuildGroupState()
      {
         super();
         this.buildingList = [];
      }
      
      private function changeTimerHandler(param1:TimerEvent) : void
      {
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_SAILBOAT_GETBUILDLISTSTATUS;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:RoomBuilding = null;
         for(_loc2_ in param1)
         {
            _loc3_ = new RoomBuilding(param1[_loc2_]);
            _loc3_.addEventListener("Build_CDOver",this.overHandler);
            this.buildingList.push(_loc3_);
         }
      }
      
      private function overHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.buildingList.indexOf(param1.currentTarget);
         this.changeBuild = [_loc2_,this.buildingList[_loc2_]];
      }
      
      public function getBuilding() : Array
      {
         return this.buildingList;
      }
      
      public function updateBuildStatus(param1:int, param2:String) : void
      {
         RoomBuilding(this.buildingList[param1])._status = param2;
         this.changeBuild = [param1,this.buildingList[param1]];
      }
      
      public function updateBuild(param1:int, param2:RoomBuilding) : void
      {
         this.buildingList[param1] = param2;
         this.changeBuild = [param1,param2];
      }
      
      public function updateBuildAll(param1:int, param2:int, param3:String) : void
      {
         RoomBuilding(this.buildingList[param1])._status = param3;
         RoomBuilding(this.buildingList[param1]).endTime = param2;
         this.changeBuild = [param1,this.buildingList[param1]];
      }
      
      public function updateBuildCDTime(param1:int, param2:int) : void
      {
         RoomBuilding(this.buildingList[param1]).endTime = param2;
         this.changeBuild = [param1,this.buildingList[param1]];
      }
      
      public function addNewRoomBuild() : void
      {
         this.buildingList.push(new RoomBuilding({
            "status":"F",
            "endTime":0
         }));
         this.changeBuild = [this.buildingList.length - 1,this.buildingList[this.buildingList.length - 1]];
      }
      
      public function isAllFreeze() : Boolean
      {
         var _loc1_:RoomBuilding = null;
         for each(_loc1_ in this.buildingList)
         {
            if(!_loc1_.isFreeze())
            {
               return false;
            }
         }
         return true;
      }
      
      public function usedBuildingNum() : int
      {
         var _loc2_:RoomBuilding = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.buildingList)
         {
            if(_loc2_.isFreeze())
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat(["changeBuild"]);
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [6];
      }
      
      [Bindable(event="propertyChange")]
      public function get changeBuild() : Array
      {
         return this._1681223522changeBuild;
      }
      
      public function set changeBuild(param1:Array) : void
      {
         var _loc2_:Object = this._1681223522changeBuild;
         if(_loc2_ !== param1)
         {
            this._1681223522changeBuild = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"changeBuild",_loc2_,param1));
            }
         }
      }
   }
}

