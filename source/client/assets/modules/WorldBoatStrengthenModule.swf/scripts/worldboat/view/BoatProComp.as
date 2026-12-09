package worldboat.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BoatProComp extends UISprite
   {
      
      private var lineBg:UISkin;
      
      public var proNameLb:Label;
      
      public var proLittleNameLb:Label;
      
      public var proValueLb:Label;
      
      private var useLb:Label;
      
      public var bellyValueLb:Label;
      
      public var yueliValueLb:Label;
      
      public var proType:int;
      
      public var strengthenType:int;
      
      public var strBtn:Button;
      
      public var costBellyOrGold:int;
      
      public var costYueli:int;
      
      private var _isMonster:Boolean;
      
      public function BoatProComp(param1:int, param2:int, param3:Boolean = false)
      {
         super();
         this.proType = param1;
         this.strengthenType = param2;
         this._isMonster = param3;
         this.proLittleNameLb = new Label(Globalization.getString("crossservershipfightmodule.2"),TextFormatLib.format_0xFFF600_12px);
         this.proLittleNameLb.x = 85;
         this.proLittleNameLb.y = 3;
         addChild(this.proLittleNameLb);
         this.proValueLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.proValueLb.x = this.proLittleNameLb.x + 35;
         this.proValueLb.y = this.proLittleNameLb.y;
         addChild(this.proValueLb);
         this.useLb = new Label(Globalization.getString("worldBoatStr.12"),TextFormatLib.format_0xFFF600_12px);
         this.useLb.x = this.proLittleNameLb.x;
         this.useLb.y = this.proValueLb.y + 23;
         addChild(this.useLb);
         this.bellyValueLb = new Label("",TextFormatLib.format_0xffb932_12px);
         this.bellyValueLb.x = this.useLb.x + 32;
         this.bellyValueLb.y = this.useLb.y;
         addChild(this.bellyValueLb);
         this.yueliValueLb = new Label("",TextFormatLib.format_0xffb932_12px);
         this.yueliValueLb.x = this.useLb.x + 32;
         this.yueliValueLb.y = this.useLb.y;
         this.strBtn = new Button("",TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.strBtn.setTextOffset(0,-2);
         this.strBtn.x = this.proLittleNameLb.x;
         this.strBtn.y = this.proLittleNameLb.y + 50;
         addChild(this.strBtn);
         if(param1 == 1)
         {
            this.proLittleNameLb.text = Globalization.getString("crossservershipfightmodule.2");
         }
         else if(param1 == 2)
         {
            this.proLittleNameLb.text = Globalization.getString("crossservershipfightmodule.3");
         }
         else if(param3)
         {
            this.proLittleNameLb.text = Globalization.getString("MonsterStrength.16");
         }
         else
         {
            this.proLittleNameLb.text = Globalization.getString("crossservershipfightmodule.4");
         }
         if(param2 == 1)
         {
            this.strBtn.text = Globalization.getString("worldBoatStr.10");
         }
         else
         {
            this.strBtn.text = Globalization.getString("worldBoatStr.11");
         }
         this.strBtn.addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      public function updataCost(param1:int, param2:int, param3:int, param4:int = 0, param5:int = 0, param6:int = 0) : void
      {
         this.costBellyOrGold = param3 + param4 * param1;
         this.costYueli = param5 + param6 * param1;
         if(param2 == 1)
         {
            this.bellyValueLb.htmlText = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.3"),this.costBellyOrGold);
         }
         else if(param2 == 2)
         {
            this.bellyValueLb.htmlText = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.4"),this.costBellyOrGold);
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         if(!this._isMonster)
         {
            AppFacade.instance.sendNotification(NoticeConst.WORLD_BOAT_STRBTN_CLICK,param1.target);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.WORLD_BOAT_MONSTER_CLICK,param1.target);
         }
      }
   }
}

