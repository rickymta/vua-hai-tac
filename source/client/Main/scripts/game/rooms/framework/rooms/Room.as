package game.rooms.framework.rooms
{
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.rooms.RoomManager;
   import game.rooms.framework.interfaces.IBasicRoomInterface;
   import game.rooms.framework.templates.Template_SailorRoom;
   import mx.events.PropertyChangeEvent;
   
   public class Room extends BindableData
   {
      
      private var _id:int;
      
      private var _level:int;
      
      private var _costBelly:int;
      
      private var _costTime:int;
      
      private var _templete:IBasicRoomInterface;
      
      private var _upgradeCostData:XML;
      
      public function Room(param1:*)
      {
         var upgradeCost:XML;
         var key:String = null;
         var data:* = param1;
         super();
         for(key in data)
         {
            this["_" + key] = data[key];
         }
         this._templete = RoomManager.instance.getRoomTemplate(this._id);
         if(!this._templete)
         {
            return;
         }
         upgradeCost = XmlManager.cabinUpgradeCost;
         if(this._templete is Template_SailorRoom)
         {
            this._upgradeCostData = XML(upgradeCost.children().(@id == _id));
         }
         else
         {
            this._upgradeCostData = XML(upgradeCost.children().(@id == _templete.upgradeID));
         }
      }
      
      public function get upgradeCostID() : int
      {
         return this._templete.upgradeID;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      private function set _102865796level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get initLv() : int
      {
         return int(this._templete.lv);
      }
      
      public function get icon() : String
      {
         return this._templete.icon;
      }
      
      public function get resourcesID() : int
      {
         return this._templete.resourceID;
      }
      
      public function get description() : String
      {
         return this._templete.info;
      }
      
      public function get name() : String
      {
         return this._templete.name;
      }
      
      public function get templete() : IBasicRoomInterface
      {
         return this._templete;
      }
      
      public function get costBelly() : int
      {
         return String(this._upgradeCostData.attribute("lv_" + (this._level + 1))).split(",")[0];
      }
      
      public function get costTime() : int
      {
         return String(this._upgradeCostData.attribute("lv_" + (this._level + 1))).split(",")[3];
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat(["level"]);
      }
      
      [Bindable(event="propertyChange")]
      public function set level(param1:int) : void
      {
         var _loc2_:Object = this.level;
         if(_loc2_ !== param1)
         {
            this._102865796level = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"level",_loc2_,param1));
            }
         }
      }
   }
}

