package pet.mvc.view.petInfo
{
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.data.pet.PetSkillData;
   import game.items.ItemQualityInfo;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import pet.mvc.mc.SkillSlot;
   import util.ChineseString;
   import util.Globalization;
   import util.openModule;
   
   public class PetInfoImgPane extends UISprite
   {
      
      public static const LOCK_SKILL:String = "lockSkill";
      
      public static const UNLOCK_SKILL:String = "unlockSkill";
      
      public static const RESET_PET:String = "resetPet";
      
      public static const KNOW_SKILL:String = "knowSkill";
      
      public static const RELIFE_PET:String = "relife_Pet";
      
      private var mcList:Array;
      
      private var _paneMC:PetInfoImgMc;
      
      private var rowNum:uint = 3;
      
      private var lineNum:uint = 5;
      
      private var skills:Array;
      
      private var selectedPos:int;
      
      private var natrueSkill:PetSkillData;
      
      private var bj_canUp:MovieClip;
      
      private var _pet:PetData;
      
      private var _petSkillWin:PetSkillNumWin;
      
      public function PetInfoImgPane()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.x = 7;
         _loc1_.y = 37;
         _loc1_.setSize(541,396);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("deputyPet.45"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 210;
         _loc2_.y = 37;
         addChild(_loc2_);
         this._paneMC = new PetInfoImgMc();
         this._paneMC.x = 4;
         this._paneMC.y = 23;
         addChild(this._paneMC);
         this._paneMC.btn_reset.setToolTip(Globalization.getString("pet.19"));
         this.initSkillList();
         this.clearInfo();
         this._paneMC.btn_lock.enabled = false;
         this._paneMC.btn_lock.addEventListener(MouseEvent.CLICK,this.lockSkill_Handler);
         this._paneMC.btn_comprehend.addEventListener(MouseEvent.CLICK,this.comprehend_Handler);
         this._paneMC.btn_reset.addEventListener(MouseEvent.CLICK,this.reset_Handler);
         this._paneMC.txt_plus.addEventListener(MouseEvent.CLICK,this.txt_plus_Handler);
         this._paneMC.btn_upnatrueSkill.addEventListener(MouseEvent.CLICK,this.clickNatureSkill_Handler);
      }
      
      private function txt_plus_Handler(param1:MouseEvent) : void
      {
         this._petSkillWin = new PetSkillNumWin();
         this._petSkillWin.itemID = 121456;
         PopUpCenter.addPopUp(PetSkillNumWin.NAME,this._petSkillWin,true,true,{
            "func":this.addSkillNum,
            "petId":this._pet.id
         });
      }
      
      public function addSkillNum(param1:int, param2:int, param3:int) : void
      {
         if(this._paneMC.txt_skillPoint.text != "0")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("blackShop.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_DEPUTPET_SKILL_POINT,{
            "petId":param1,
            "itemID":param2,
            "useNum":param3
         });
      }
      
      private function clickNatureSkill_Handler(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_PETDEPUT_NATURESKILL_UP,true,[this._pet.id,1]);
      }
      
      private function clickResetPet_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(RELIFE_PET));
      }
      
      private function reset_Handler(param1:MouseEvent) : void
      {
         if(PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            return;
         }
         dispatchEvent(new Event(RESET_PET));
      }
      
      private function comprehend_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(new Event(KNOW_SKILL));
      }
      
      private function lockSkill_Handler(param1:MouseEvent) : void
      {
         var _loc2_:PetSkillData = this.skills[this.selectedPos];
         if(!_loc2_)
         {
            return;
         }
         if(_loc2_.lock == 0)
         {
            dispatchEvent(new DataEvent(LOCK_SKILL,false,false,_loc2_.id.toString()));
         }
         else
         {
            dispatchEvent(new DataEvent(UNLOCK_SKILL,false,false,_loc2_.id.toString()));
         }
      }
      
      private function initSkillList() : void
      {
         var _loc3_:SkillSlot = null;
         this.mcList = [];
         this._paneMC.skillList.lineMaxChildrenNumber = this.lineNum;
         this._paneMC.skillList.rowMaxChildrenNumber = this.rowNum;
         this._paneMC.skillList.lineSpace = 6;
         var _loc1_:uint = this.lineNum * this.rowNum;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = new SkillSlot();
            _loc3_.addEventListener(MouseEvent.CLICK,this.clickSkill_Handler);
            this._paneMC.skillList.addChild(_loc3_);
            this.mcList.push(_loc3_);
            _loc2_++;
         }
      }
      
      public function getPoint(param1:Sprite, param2:Point) : Point
      {
         param2 = param1.parent.localToGlobal(param2);
         return this.globalToLocal(param2);
      }
      
      private function clickSkill_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this._paneMC.btn_lock.enabled = false;
         var _loc2_:SkillSlot = param1.currentTarget as SkillSlot;
         var _loc3_:int = this.selectedPos;
         var _loc4_:int = this.mcList.indexOf(_loc2_);
         var _loc5_:PetSkillData = this.skills[_loc4_];
         if(_loc5_ == null)
         {
            return;
         }
         this.selectedPos = _loc4_;
         SkillSlot(this.mcList[_loc3_]).filters = [];
         _loc2_.filters = [FilterLib.glow_inner_0xFF9900];
         if(_loc5_.lock == 1)
         {
            this._paneMC.btn_lock.enabled = true;
            this._paneMC.btn_lock.text = Globalization.getString("pet.20");
         }
         else if(_loc5_.lv > 0)
         {
            this._paneMC.btn_lock.enabled = true;
            this._paneMC.btn_lock.text = Globalization.getString("pet.17");
         }
      }
      
      public function playSkill() : void
      {
         var _loc3_:Bitmap = null;
         PopUpCenter.removePopUp(PetSkillNumWin.NAME);
         var _loc1_:Point = this._paneMC.txt_skillPoint.localToGlobal(new Point(40,-10));
         var _loc2_:int = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = AssetManager.getImg("grainYellow");
            _loc3_.x = this._petSkillWin.x;
            _loc3_.y = this._petSkillWin.y;
            Core.stg.addChild(_loc3_);
            TweenMax.to(_loc3_,0.2 + _loc2_ * 0.2,{
               "x":_loc1_.x,
               "y":_loc1_.y,
               "visible":false,
               "onComplete":this.expBallComplete,
               "onCompleteParams":[_loc3_]
            });
            _loc2_++;
         }
      }
      
      private function expBallComplete(param1:Bitmap) : void
      {
         param1.parent && param1.parent.removeChild(param1);
         param1.bitmapData.dispose();
         param1 = null;
      }
      
      public function setData(param1:PetData) : void
      {
         if(param1)
         {
            this._pet = param1;
            this._paneMC.icon.dispose();
            this._paneMC.btn_comprehend.enabled = false;
            this._paneMC.btn_lock.enabled = false;
            this._paneMC.btn_reset.enabled = false;
            this._paneMC.addChild(this._paneMC.icon);
            this.mcList[this.selectedPos] && (SkillSlot(this.mcList[this.selectedPos]).filters = []);
            this.selectedPos = 0;
            this._paneMC.txt_petname.htmlText = "";
            if(param1)
            {
               this._paneMC.icon.init(int(param1.action_tempID));
               this._paneMC.icon.x = 70;
               this._paneMC.icon.y = 160;
               if(param1.petUIoffset.length == 2)
               {
                  if(int(param1.petUIoffset[0]) > 10000)
                  {
                     this._paneMC.icon.x -= int(param1.petUIoffset[0]) - 10000;
                  }
                  else
                  {
                     this._paneMC.icon.x += int(param1.petUIoffset[0]);
                  }
                  if(int(param1.petUIoffset[1]) > 10000)
                  {
                     this._paneMC.icon.y -= int(param1.petUIoffset[1] - 10000);
                  }
                  else
                  {
                     this._paneMC.icon.y += int(param1.petUIoffset[1]);
                  }
               }
            }
            this.updatePetUpInfo(param1);
            this.updateSKillInfo(param1);
            if(param1)
            {
               if(param1.lv > param1.levelMax)
               {
                  param1.lv = param1.levelMax;
               }
               if(param1.type)
               {
                  this._paneMC.txt_petname.htmlText = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.quality)) + "\">" + "Lv." + param1.lv + "  " + param1.name + "(" + param1.type + ")" + "</font>";
               }
               else
               {
                  this._paneMC.txt_petname.htmlText = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.quality)) + "\">" + "Lv." + param1.lv + "  " + param1.name + "</font>";
               }
               this._paneMC.btn_reset.enabled = true;
               this._paneMC.btn_upnatrueSkill.visible = param1.getNatural_skill() != null;
            }
         }
         else
         {
            this.clearInfo();
         }
      }
      
      public function updateGrowValue(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(param1 >= param2 && param3 >= param4)
         {
            this.bj_canUp = this.bj_canUp || AssetManager.getMc("pet.CanUp_bjMC");
            this.bj_canUp.x = 16;
            this.bj_canUp.y = 182;
            this.bj_canUp.parent || this._paneMC.addChild(this.bj_canUp);
         }
         else
         {
            this.bj_canUp && this.bj_canUp.parent && this.bj_canUp.parent.removeChild(this.bj_canUp);
         }
      }
      
      public function updatePetUpInfo(param1:PetData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         if(param1.lv > param1.levelMax)
         {
            param1.lv = param1.levelMax;
         }
         if(_loc2_)
         {
            if(param1)
            {
               _loc4_ = int(param1.expUpgradeID);
               _loc3_ = int(UpgradeManager.instance.getNeedExpBylevel(_loc4_,param1.lv + 1));
            }
         }
         try
         {
            this._paneMC.bar.updateProgressByVal(param1.exp,_loc3_);
         }
         catch(e:Error)
         {
         }
         if(param1)
         {
            this._paneMC.txt_exp.text = "EXP " + this.localValue(param1.exp) + "/" + this.localValue(_loc3_);
            this._paneMC.txt_skillPoint.text = param1.know_points.toString();
            this._paneMC.btn_comprehend.enabled = Boolean(param1.know_points > 0);
            this._paneMC.petKill.addEventListener(MouseEvent.CLICK,this.petKillHandler);
         }
         else
         {
            this._paneMC.txt_exp.text = "";
            this._paneMC.txt_skillPoint.text = "";
            this._paneMC.btn_comprehend.enabled = false;
         }
      }
      
      private function petKillHandler(param1:MouseEvent) : void
      {
         var _loc2_:PetSkillWindow = null;
         if(this._pet)
         {
            _loc2_ = new PetSkillWindow();
            PopUpCenter.addPopUp(PetSkillWindow.NAME,_loc2_,true,true,this._pet);
         }
      }
      
      public function updateSKillInfo(param1:PetData) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            this.skills = param1.skillList.sortOn("lv");
            _loc2_ = int(this.skills.length);
            this.setSkills(this.skills,_loc2_,param1.maxSkillSlot);
            this.setNatrueSkill(param1.getNatural_skill());
            this._paneMC.txt_skillPoint.text = param1.know_points.toString();
            this._paneMC.btn_comprehend.enabled = Boolean(param1.know_points > 0);
         }
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
      
      public function clearInfo() : void
      {
         this._paneMC.icon.dispose();
         this._paneMC.txt_exp.text = "";
         this._paneMC.txt_petname.text = "";
         this._paneMC.txt_skillPoint.text = "";
         this._paneMC.btn_comprehend.enabled = false;
         this._paneMC.btn_lock.enabled = false;
         this._paneMC.btn_reset.enabled = false;
         this.skills = [];
         this.setSkills(this.skills,0,0);
         this._paneMC.natrueSkill.icon.clear();
         this._paneMC.bar.updateProgressByVal(0,0);
         this.natrueSkill = null;
         this._pet = null;
         this._paneMC.btn_upnatrueSkill.visible = false;
         this._paneMC.natrueSkill.visible = false;
      }
      
      private function setNatrueSkill(param1:PetSkillData) : void
      {
         this._paneMC.natrueSkill.icon.clear();
         this.natrueSkill = param1;
         if(param1 == null)
         {
            this._paneMC.natrueSkill.visible = false;
            return;
         }
         this._paneMC.natrueSkill.visible = true;
         this._paneMC.natrueSkill.setData(param1);
      }
      
      private function setSkills(param1:Array, param2:int, param3:int) : void
      {
         var _loc6_:PetSkillData = null;
         var _loc4_:uint = this.mcList.length;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            SkillSlot(this.mcList[_loc5_]).icon.clear();
            SkillSlot(this.mcList[_loc5_])._skill = null;
            _loc6_ = param1[_loc5_];
            if(_loc5_ + 1 > param3)
            {
               SkillSlot(this.mcList[_loc5_]).visible = false;
            }
            else
            {
               SkillSlot(this.mcList[_loc5_]).visible = true;
               SkillSlot(this.mcList[_loc5_]).setState(SkillSlot.CLOSE);
               if(param2 > _loc5_)
               {
                  SkillSlot(this.mcList[_loc5_]).setState();
                  if(_loc6_)
                  {
                     if(_loc6_.lv != 0)
                     {
                        SkillSlot(this.mcList[_loc5_]).setData(_loc6_);
                        if(_loc6_.lock)
                        {
                           SkillSlot(this.mcList[_loc5_]).setState(SkillSlot.LOCK);
                        }
                     }
                  }
               }
            }
            _loc5_++;
         }
      }
   }
}

