package worldboat.view
{
   import flash.events.Event;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   import worldboat.mediator.WorldBoatStrengthenMediator;
   
   public class WorldBoatStrengthenWindow extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      private var comBg:UISkin;
      
      public var boatStrengthenComp:BoatStrengthComp;
      
      public var monsterStrengthPanel:MonsterStrengthPanel;
      
      public var boatIdArr:Array = [];
      
      public var boatNameArr:Array = [];
      
      private var boatValueSkin:UISkin;
      
      public var boatValueLb:Label;
      
      public function WorldBoatStrengthenWindow()
      {
         super(690,500);
         this.allowDrag = false;
         this.comBg = UIManager.getUISkin("group_bg");
         this.comBg.x = 10;
         this.comBg.y = 55;
         this.comBg.width = 670;
         this.comBg.height = 425;
         addChild(this.comBg);
         setTitleImageData(AssetManager.getImgData("worldBoatStrengthenTitle"),-20);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("worldBoatStrengthen.2"),Globalization.getString("MonsterStrength.1")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 12;
         this.tab.y = 50;
         addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = 3;
         _loc1_.y = this.tab.y - 25;
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         this.initComp();
         this.upDataBoatFace(1,1);
         this.initNameXml();
         this.boatValueSkin = UIManager.getUISkin("worldBoatValue");
         this.boatValueSkin.x = 110;
         this.boatValueSkin.y = 60;
         addChild(this.boatValueSkin);
         this.boatValueLb = new Label("",TextFormatLib.gold_14px);
         this.boatValueLb.x = this.boatValueSkin.x + this.boatValueSkin.width + 5;
         this.boatValueLb.y = this.boatValueSkin.y + 10;
         addChild(this.boatValueLb);
         AppFacade.instance.registerMediator(new WorldBoatStrengthenMediator(this));
      }
      
      private function initComp() : void
      {
         this.boatStrengthenComp = new BoatStrengthComp();
         this.boatStrengthenComp.x = -15;
         this.boatStrengthenComp.y = 0;
         this.tab.addToTab(this.boatStrengthenComp,0);
         this.monsterStrengthPanel = new MonsterStrengthPanel();
         this.monsterStrengthPanel.x = -15;
         this.monsterStrengthPanel.y = 0;
         this.tab.addToTab(this.monsterStrengthPanel,1);
      }
      
      private function initNameXml() : void
      {
         var _loc1_:String = XmlManager.worldBoatWar.children().attribute("boatView");
         var _loc2_:Array = _loc1_.split(",");
         var _loc3_:String = _loc2_[0];
         var _loc4_:String = _loc2_[1];
         this.boatIdArr = _loc3_.split("|");
         this.boatNameArr = _loc4_.split("|");
      }
      
      public function upDataBoatFace(param1:int, param2:int = 1) : void
      {
         if(param1 == 0)
         {
            param1 = 1;
         }
         var _loc3_:String = param1.toString();
         var _loc4_:int = this.boatIdArr.indexOf(_loc3_);
         var _loc5_:String = this.boatNameArr[_loc4_];
         this.boatStrengthenComp.updateBoatFace(param1);
         this.boatStrengthenComp.boatName.text = _loc5_;
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex == 0)
         {
            this.monsterStrengthPanel.visible = false;
            this.boatStrengthenComp.visible = true;
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GETNEPINFO);
            this.boatStrengthenComp.visible = false;
            this.monsterStrengthPanel.visible = true;
            if(WorldBoatStrengthenMediator.isOpen)
            {
               this.monsterStrengthPanel.hpComp.strBtn.enabled = false;
               this.monsterStrengthPanel.attComp.strBtn.enabled = false;
            }
            else
            {
               this.monsterStrengthPanel.hpComp.strBtn.enabled = true;
               this.monsterStrengthPanel.attComp.strBtn.enabled = true;
            }
         }
         this.boatValueLb.visible = this.boatValueSkin.visible = this.boatStrengthenComp.visible;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(WorldBoatStrengthenMediator.NAME);
         PopUpCenter.removePopUp(BoatChangeWindow.NAME);
         super.dispose();
         if(this.boatStrengthenComp._batchStrengthen)
         {
            this.boatStrengthenComp._batchStrengthen.isLive = false;
            if(this.boatStrengthenComp._batchStrengthen.isShow)
            {
               this.boatStrengthenComp._batchStrengthen.close();
            }
            else
            {
               this.boatStrengthenComp._batchStrengthen.dispose();
            }
         }
         if(this.monsterStrengthPanel._batchStrengthen)
         {
            this.monsterStrengthPanel._batchStrengthen.isLive = false;
            if(this.monsterStrengthPanel._batchStrengthen.isShow)
            {
               this.monsterStrengthPanel._batchStrengthen.close();
            }
            else
            {
               this.monsterStrengthPanel._batchStrengthen.dispose();
            }
         }
      }
   }
}

