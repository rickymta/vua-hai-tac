package Sweepstakes.view
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class GameTwoItem extends UISprite
   {
      
      public static const GAMETWOITEMNO:String = "GAMETWOITEMNO";
      
      public var textNum:Label;
      
      public var textNum1:Label;
      
      public var bigBg:UISkin;
      
      public var bigBg1:UISkin;
      
      public var redAwardIcon1:UISkin;
      
      public var slot:Slot;
      
      public var group:int;
      
      public var isGua:Boolean;
      
      public var isGua1:Boolean;
      
      public var sp:UISprite;
      
      public var sp1:UISprite;
      
      public var isOpenMC:MovieClip;
      
      public var buringMC:MovieClip;
      
      private var curName:String;
      
      private var selectCompName:String;
      
      public var selectTypeId:int;
      
      public var redOpenMC:MovieClip;
      
      public function GameTwoItem()
      {
         super();
         this.sp = new UISprite();
         this.sp.name = "group_0";
         this.addChild(this.sp);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(50,50);
         _loc1_.x = 21;
         _loc1_.y = 15;
         this.sp.addChild(_loc1_);
         this.bigBg = UIManager.getUISkin("guaguaBg");
         this.bigBg.x = 10;
         this.bigBg.y = 9;
         this.sp.addChild(this.bigBg);
         this.sp.addEventListener(MouseEvent.CLICK,this.bigBgHandler);
         this.sp1 = new UISprite();
         this.sp1.name = "group_1";
         this.addChild(this.sp1);
         this.slot = new Slot();
         this.slot.x = 21;
         this.slot.y = 75;
         this.slot.visible = false;
         this.sp1.addChild(this.slot);
         this.bigBg1 = UIManager.getUISkin("guaguaBg");
         this.bigBg1.x = 9;
         this.bigBg1.y = 69;
         this.sp1.addChild(this.bigBg1);
         this.redAwardIcon1 = UIManager.getUISkin("guaguaBg1");
         this.redAwardIcon1.x = 9;
         this.redAwardIcon1.y = 69;
         this.redAwardIcon1.visible = false;
         this.sp1.addChild(this.redAwardIcon1);
         this.sp1.addEventListener(MouseEvent.CLICK,this.bigBg1Handler);
         this.isOpenMC = AssetManager.getMc("cleanBg");
         this.isOpenMC.x = 45;
         this.isOpenMC.y = 40;
         this.addChild(this.isOpenMC);
         this.isOpenMC.mouseEnabled = false;
         this.isOpenMC.visible = false;
         this.isOpenMC.gotoAndStop(1);
         this.buringMC = AssetManager.getMc("buringFire");
         this.buringMC.x = 46;
         this.buringMC.y = 40;
         this.addChild(this.buringMC);
         this.buringMC.visible = false;
         this.buringMC.gotoAndStop(1);
         this.redOpenMC = AssetManager.getMc("bossCleanBg");
         this.redOpenMC.x = 46;
         this.redOpenMC.y = 40;
         this.addChild(this.redOpenMC);
         this.redOpenMC.visible = false;
         this.redOpenMC.gotoAndStop(1);
      }
      
      public function resetMCXY(param1:int, param2:Boolean = false, param3:Boolean = false) : void
      {
         if(param2)
         {
            if(Boolean(this.buringMC) && Boolean(this.buringMC.parent))
            {
               this.buringMC.parent.removeChild(this.buringMC);
            }
            this.buringMC = AssetManager.getMc("buringFire");
            this.buringMC.x = 46;
            this.buringMC.y = param1;
            this.addChild(this.buringMC);
            this.buringMC.visible = false;
            this.buringMC.gotoAndStop(1);
            return;
         }
         if(param3)
         {
            if(Boolean(this.redOpenMC) && Boolean(this.redOpenMC.parent))
            {
               this.redOpenMC.parent.removeChild(this.redOpenMC);
            }
            this.redOpenMC = AssetManager.getMc("bossCleanBg");
            this.redOpenMC.x = 46;
            this.redOpenMC.y = param1;
            this.addChild(this.redOpenMC);
            this.redOpenMC.visible = false;
            this.redOpenMC.gotoAndStop(1);
            return;
         }
         if(Boolean(this.isOpenMC) && Boolean(this.isOpenMC.parent))
         {
            this.isOpenMC.parent.removeChild(this.isOpenMC);
         }
         this.isOpenMC = AssetManager.getMc("cleanBg");
         this.isOpenMC.x = 45;
         this.isOpenMC.y = 40;
         this.isOpenMC.visible = false;
         this.isOpenMC.mouseEnabled = false;
         this.isOpenMC.gotoAndStop(1);
         this.addChild(this.isOpenMC);
         if(Boolean(this.buringMC) && Boolean(this.buringMC.parent))
         {
            this.buringMC.parent.removeChild(this.buringMC);
         }
         this.buringMC = AssetManager.getMc("buringFire");
         this.buringMC.x = 46;
         this.buringMC.y = param1;
         this.addChild(this.buringMC);
         this.buringMC.visible = false;
         this.buringMC.gotoAndStop(1);
         if(Boolean(this.redOpenMC) && Boolean(this.redOpenMC.parent))
         {
            this.redOpenMC.parent.removeChild(this.redOpenMC);
         }
         this.redOpenMC = AssetManager.getMc("bossCleanBg");
         this.redOpenMC.x = 46;
         this.redOpenMC.y = param1;
         this.addChild(this.redOpenMC);
         this.redOpenMC.visible = false;
         this.redOpenMC.gotoAndStop(1);
      }
      
      private function bigBg1Handler(param1:MouseEvent) : void
      {
         if(!this.isGua1)
         {
            this.selectCompName = "group_1";
            this.selectTypeId = 1;
            AppFacade.instance.sendNotification(NoticeConst.GAME_ONE_LITTLE_CLICK_NAME,this.selectCompName);
            dispatchEvent(new DataEvent(GAMETWOITEMNO,false,false,this.group + "_1"));
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("sweepStakes.25"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function bigBgHandler(param1:MouseEvent) : void
      {
         if(!this.isGua)
         {
            this.selectCompName = "group_0";
            this.selectTypeId = 0;
            AppFacade.instance.sendNotification(NoticeConst.GAME_ONE_LITTLE_CLICK_NAME,this.selectCompName);
            dispatchEvent(new DataEvent(GAMETWOITEMNO,false,false,this.group + "_0"));
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("sweepStakes.25"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      public function setData(param1:Object, param2:int, param3:String = "") : void
      {
         this.group = param2;
         this.curName = param3;
         var _loc4_:SlotTemplete = new SlotTemplete();
         if(param1.num1 > -1)
         {
            this.isGua = true;
            this.setNum(param1.num1);
            if(this.selectCompName == param3)
            {
               this.bigBg.visible = true;
            }
            else
            {
               this.bigBg.visible = false;
               this.isOpenMC.visible = true;
               this.isOpenMC.gotoAndStop(this.isOpenMC.totalFrames - 1);
            }
         }
         else
         {
            this.isGua = false;
            this.bigBg.visible = true;
         }
         if(param1.num2.hasOwnProperty("id"))
         {
            this.slot.visible = true;
            if(this.selectCompName == param3)
            {
               this.bigBg1.visible = false;
               this.redAwardIcon1.visible = true;
            }
            else
            {
               this.bigBg1.visible = false;
               this.redAwardIcon1.visible = false;
            }
            this.isGua1 = true;
            _loc4_.tempID = param1.num2.id;
            _loc4_.num = param1.num2.num;
            this.slot.setItem(_loc4_,false,false,false,false);
         }
         else
         {
            this.slot.visible = false;
            this.bigBg1.visible = false;
            this.redAwardIcon1.visible = true;
            this.isGua1 = false;
         }
      }
      
      public function setNum(param1:int) : void
      {
         var _loc2_:String = "Num" + int(param1 / 10);
         var _loc3_:UISkin = UIManager.getUISkin(_loc2_);
         _loc3_.x = 30;
         _loc3_.y = 30;
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("Num" + int(param1 % 10));
         _loc4_.x = 45;
         _loc4_.y = 30;
         this.addChild(_loc4_);
      }
   }
}

