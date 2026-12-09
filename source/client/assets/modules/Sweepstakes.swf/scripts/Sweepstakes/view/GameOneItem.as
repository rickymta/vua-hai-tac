package Sweepstakes.view
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class GameOneItem extends UISprite
   {
      
      public static const SWEEPOWNSTAKE:String = "SWEEPOWNSTAKE";
      
      public var numTxt:Label;
      
      private var curLittleName:String;
      
      public function GameOneItem()
      {
         super();
      }
      
      public function setData(param1:Object, param2:String, param3:String = "") : void
      {
         var _loc7_:GameOneSmallItem = null;
         var _loc8_:int = 0;
         this.curLittleName = param3;
         var _loc4_:UISkin = UIManager.getUISkin("sweepGame" + param2);
         _loc4_.x = -20;
         _loc4_.y = 75;
         this.addChild(_loc4_);
         var _loc5_:int = 0;
         while(_loc5_ < 3)
         {
            _loc7_ = new GameOneSmallItem();
            _loc7_.buttonMode = true;
            _loc7_.x = 90 * _loc5_ + 53;
            _loc7_.y = 55;
            _loc7_.name = "num" + String(_loc5_ + 1);
            _loc8_ = int(_loc7_.getChildIndex(_loc7_.bigBg));
            _loc7_.setData(param1["num" + String(_loc5_ + 1)],param2,_loc5_,_loc7_.name,this.curLittleName,_loc8_);
            _loc7_.addEventListener(MouseEvent.CLICK,this.itemHandler);
            this.addChild(_loc7_);
            _loc5_++;
         }
         var _loc6_:UISkin = UIManager.getUISkin("split_line");
         _loc6_.x = -15;
         _loc6_.y = 126;
         _loc6_.width = 335;
         this.addChild(_loc6_);
      }
      
      private function itemHandler(param1:MouseEvent) : void
      {
         var _loc2_:GameOneSmallItem = GameOneSmallItem(param1.currentTarget);
         if(!_loc2_.isGua)
         {
            AppFacade.instance.sendNotification(NoticeConst.GAME_ONE_LITTLE_CLICK_NAME,_loc2_.name);
            dispatchEvent(new DataEvent(SWEEPOWNSTAKE,false,false,_loc2_.group + "_" + _loc2_.index));
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("sweepStakes.25"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
   }
}

import flash.display.MovieClip;
import game.manager.AssetManager;
import game.manager.UIManager;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import mmo.ui.control.slot.Slot;
import mmo.ui.control.slot.SlotTemplete;

class GameOneSmallItem extends UISprite
{
   
   public var bigBg:UISkin;
   
   public var slot:Slot;
   
   public var group:int;
   
   public var index:int;
   
   public var isGua:Boolean;
   
   public var isOpenMC:MovieClip;
   
   public var buringMC:MovieClip;
   
   public var redOpenMC:MovieClip;
   
   public var clickId:int;
   
   public var redAwardIcon:UISkin;
   
   public function GameOneSmallItem()
   {
      super();
      var _loc1_:UISkin = UIManager.getUISkin("group_bg");
      _loc1_.setSize(50,50);
      _loc1_.x = 21;
      _loc1_.y = 15;
      this.addChild(_loc1_);
      this.slot = new Slot();
      this.slot.x = 21;
      this.slot.y = 16;
      this.addChild(this.slot);
      this.isOpenMC = AssetManager.getMc("cleanBg");
      this.isOpenMC.x = 45;
      this.isOpenMC.y = 40;
      this.addChild(this.isOpenMC);
      this.isOpenMC.visible = false;
      this.isOpenMC.gotoAndStop(1);
      this.redOpenMC = AssetManager.getMc("bossCleanBg");
      this.redOpenMC.x = 46;
      this.redOpenMC.y = 40;
      this.addChild(this.redOpenMC);
      this.redOpenMC.visible = false;
      this.redOpenMC.gotoAndStop(1);
      this.buringMC = AssetManager.getMc("buringFire");
      this.buringMC.x = 46;
      this.buringMC.y = 40;
      this.addChild(this.buringMC);
      this.buringMC.visible = false;
      this.buringMC.gotoAndStop(1);
      this.bigBg = UIManager.getUISkin("guaguaBg");
      this.bigBg.x = 10;
      this.bigBg.y = 9;
      this.addChild(this.bigBg);
      this.redAwardIcon = UIManager.getUISkin("guaguaBg1");
      this.redAwardIcon.x = 9;
      this.redAwardIcon.y = 9;
      this.redAwardIcon.visible = false;
      this.addChild(this.redAwardIcon);
   }
   
   public function setData(param1:*, param2:String, param3:int, param4:String, param5:String, param6:int) : void
   {
      this.group = int(param2) - 1;
      this.index = int(param3);
      this.clickId = int(param3);
      var _loc7_:SlotTemplete = new SlotTemplete();
      if(param1 is int)
      {
         this.slot.visible = false;
         if(param1 > -1)
         {
            if(param4 == param5)
            {
               this.setNum(param1,param6,true);
            }
            else
            {
               this.setNum(param1);
            }
            if(param4 == param5)
            {
               if(this.index == 2)
               {
                  this.redAwardIcon.visible = true;
                  this.bigBg.visible = false;
               }
               else
               {
                  this.bigBg.visible = true;
                  this.redAwardIcon.visible = false;
               }
            }
            else
            {
               this.bigBg.visible = false;
               this.redAwardIcon.visible = false;
               this.isOpenMC.visible = true;
               this.isOpenMC.gotoAndStop(this.isOpenMC.totalFrames - 1);
            }
            this.isGua = true;
         }
         else
         {
            if(this.index == 2)
            {
               this.redAwardIcon.visible = true;
               this.bigBg.visible = false;
            }
            else
            {
               this.bigBg.visible = true;
               this.redAwardIcon.visible = false;
            }
            this.isGua = false;
         }
      }
      else
      {
         this.slot.visible = true;
         if(param1.hasOwnProperty("id"))
         {
            if(param4 == param5)
            {
               if(this.index == 2)
               {
                  this.redAwardIcon.visible = true;
                  this.bigBg.visible = false;
               }
               else
               {
                  this.bigBg.visible = true;
                  this.redAwardIcon.visible = false;
               }
            }
            else
            {
               this.bigBg.visible = false;
               this.redAwardIcon.visible = false;
            }
            this.isGua = true;
            _loc7_.tempID = param1.id;
            _loc7_.num = param1.num;
            this.slot.setItem(_loc7_,false,false,false,false);
         }
         else
         {
            if(this.index == 2)
            {
               this.redAwardIcon.visible = true;
               this.bigBg.visible = false;
            }
            else
            {
               this.bigBg.visible = true;
               this.redAwardIcon.visible = false;
            }
            this.isGua = false;
         }
      }
   }
   
   public function setNum(param1:int, param2:int = 0, param3:Boolean = false) : void
   {
      var _loc4_:String = "Num" + int(param1 / 10);
      var _loc5_:UISkin = UIManager.getUISkin(_loc4_);
      _loc5_.x = 30;
      _loc5_.y = 30;
      var _loc6_:UISkin = UIManager.getUISkin("Num" + int(param1 % 10));
      _loc6_.x = 45;
      _loc6_.y = 30;
      if(param3)
      {
         this.addChildAt(_loc5_,param2 - 3);
         this.addChildAt(_loc6_,param2 - 3);
      }
      else
      {
         this.addChild(_loc5_);
         this.addChild(_loc6_);
      }
   }
}
