package collections.view
{
   import collections.view.activation.CollectionActivationPopup;
   import collections.view.upgrade.UpgradePopup;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TeamUI extends UISprite
   {
      
      public var teamBg:UISkin;
      
      public var teamSelectedBg:UISkin;
      
      public var teamName:Label;
      
      public var activateBtn:Button;
      
      public var upgradeBtn:Button;
      
      public var activatedStatus:UISkin;
      
      private var _data:XML;
      
      private var _serverData:Object;
      
      private var slotClaz:Class;
      
      private var activationClaz:Class;
      
      private var teamSizeToPosition:Dictionary = new Dictionary();
      
      public function TeamUI(slotClaz:Class, activationClaz:Class, data:XML)
      {
         super();
         this._data = data;
         this.slotClaz = slotClaz;
         this.activationClaz = activationClaz;
         this.teamSizeToPosition[1] = [{
            "x":47,
            "y":64
         }];
         this.teamSizeToPosition[2] = [{
            "x":47,
            "y":30
         },{
            "x":47,
            "y":94
         }];
         this.teamSizeToPosition[3] = [{
            "x":16,
            "y":30
         },{
            "x":76,
            "y":30
         },{
            "x":47,
            "y":94
         }];
         this.teamSizeToPosition[4] = [{
            "x":16,
            "y":30
         },{
            "x":76,
            "y":30
         },{
            "x":16,
            "y":94
         },{
            "x":76,
            "y":94
         }];
         this.teamBg = UIManager.getUISkin("collections.teamBg");
         addChild(this.teamBg);
         this.teamSelectedBg = UIManager.getUISkin("collections.teamSelectedBg");
         this.teamSelectedBg.visible = false;
         addChild(this.teamSelectedBg);
         this.teamName = new Label(data.@name,TextFormatLib.format_0xffffff_14px);
         this.teamName.x = this.teamBg.x + this.teamBg.width / 2 - this.teamName.width / 2;
         this.teamName.y = 2;
         this.addChild(this.teamName);
         this.activateBtn = new Button(Globalization.getString("collections.7"),null,76,UIManager.getMultiUISkin("collections.btn"));
         this.activateBtn.x = 31;
         this.activateBtn.y = 154;
         this.addChild(this.activateBtn);
         this.activateBtn.addEventListener(MouseEvent.CLICK,this.onActivate);
         this.upgradeBtn = new Button(Globalization.getString("collections.6"),null,76,UIManager.getMultiUISkin("collections.btn"));
         this.upgradeBtn.x = 31;
         this.upgradeBtn.y = 186;
         this.addChild(this.upgradeBtn);
         this.upgradeBtn.addEventListener(MouseEvent.CLICK,this.onUpgrade);
         this.activatedStatus = UIManager.getUISkin("collections.activatedStatus");
         this.activatedStatus.x = 25;
         this.activatedStatus.y = 148;
         this.addChild(this.activatedStatus);
         this.activatedStatus.visible = false;
      }
      
      public function select(value:Boolean) : void
      {
         this.teamSelectedBg.visible = value;
         this.teamBg.visible = !value;
      }
      
      public function refresh(serverData:Object) : void
      {
         this._serverData = serverData;
         this.activatedStatus.visible = serverData.active != 0;
         this.activateBtn.visible = serverData.active == 0;
         this.upgradeBtn.enabled = serverData.active != 0;
         this.initSlots(this.data.@collection.split(","),serverData);
      }
      
      private function onActivate(event:MouseEvent) : void
      {
         var win:CollectionActivationPopup = new CollectionActivationPopup();
         PopUpCenter.addPopUp(CollectionActivationPopup.NAME,win,true,true);
         win.setData(this.activationClaz,this.data,this._serverData);
      }
      
      private function onUpgrade(event:MouseEvent) : void
      {
         var win:UpgradePopup = new UpgradePopup();
         PopUpCenter.addPopUp(UpgradePopup.NAME,win,true,true);
         win.setData(this.slotClaz,this.data,this._serverData);
      }
      
      private function initSlots(ids:Array, serverData:Object) : void
      {
         var s:SlotUI = null;
         for(var i:int = 0; i < ids.length; i++)
         {
            s = new this.slotClaz();
            addChild(s);
            s.setData(ids[i]);
            s.x = this.teamSizeToPosition[ids.length][i].x;
            s.y = this.teamSizeToPosition[ids.length][i].y;
            if(serverData.collection[ids[i]] == 0)
            {
               s.filters = [FilterLib.enbaleFilter];
            }
            else
            {
               s.filters = [];
            }
         }
      }
      
      public function get data() : XML
      {
         return this._data;
      }
      
      public function set data(value:XML) : void
      {
         this._data = value;
      }
      
      public function getLevel() : String
      {
         if(Boolean(this._serverData))
         {
            if(this._serverData.active > 0)
            {
               return this._serverData.level.toString();
            }
            return "";
         }
         return "";
      }
      
      public function get collectionId() : int
      {
         return this._data.@id;
      }
      
      public function activate() : void
      {
         this.activatedStatus.visible = true;
         this.activateBtn.visible = false;
         this.upgradeBtn.enabled = true;
      }
   }
}

