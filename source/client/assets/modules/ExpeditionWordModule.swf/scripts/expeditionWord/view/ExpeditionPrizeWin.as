package expeditionWord.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.WindowModel;
   import util.Globalization;
   
   public class ExpeditionPrizeWin extends WindowModel
   {
      
      public static const NAME:String = "ExpeditionPrizeWin";
      
      private var titleBg:UISkin;
      
      private var panelBg:UISkin;
      
      public var boxItem:UIBox;
      
      public var sureBtn:Button;
      
      private var sp:UISprite;
      
      private var goldSp:UISprite;
      
      public function ExpeditionPrizeWin()
      {
         super();
         this.allowDrag = false;
         this.sp = new UISprite();
         addChild(this.sp);
         this.goldSp = new UISprite();
         this.goldSp.visible = false;
         addChild(this.goldSp);
         this.panelBg = UIManager.getUISkin("BloodWarIcon6");
         this.panelBg.setSize(800,190);
         this.sp.addChild(this.panelBg);
         this.titleBg = UIManager.getUISkin("expeditionItemTitle");
         this.titleBg.x = 304;
         this.titleBg.y = -55;
         this.sp.addChild(this.titleBg);
         this.boxItem = new UIBox();
         this.boxItem.rowMaxChildrenNumber = 1;
         this.boxItem.lineMaxChildrenNumber = 4;
         this.boxItem.rowSpace = 80;
         this.boxItem.x = 315;
         this.boxItem.y = 60;
         this.sp.addChild(this.boxItem);
         this.sureBtn = new Button(Globalization.getString("petSkillPill.5"),TextFormatLib.format_0xFFB932_12px_songti,60,UIManager.getMultiUISkin("btn_normal"));
         this.sureBtn.x = 370;
         this.sureBtn.y = 140;
         this.sp.addChild(this.sureBtn);
         this.sureBtn.addEventListener(MouseEvent.CLICK,this.sureBtnHandler);
      }
      
      private function sureBtnHandler(param1:MouseEvent) : void
      {
         this.closePanl();
         AppFacade.instance.sendNotification(NoticeConst.CS_JOINGOLDEXPEDITION);
      }
      
      public function closePanl() : void
      {
         this.close();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:Slot = null;
         var _loc4_:SlotTemplete = null;
         while(this.boxItem.numChildren)
         {
            this.boxItem.removeChildAt(0);
         }
         for(_loc2_ in param1)
         {
            _loc3_ = new Slot();
            _loc4_ = new SlotTemplete();
            _loc4_.tempID = _loc2_;
            _loc4_.num = param1[_loc2_];
            _loc3_.setItem(_loc4_,false,false,false,false);
            this.boxItem.addChild(_loc3_);
         }
         this.boxItem.freshByFixWidth();
      }
   }
}

