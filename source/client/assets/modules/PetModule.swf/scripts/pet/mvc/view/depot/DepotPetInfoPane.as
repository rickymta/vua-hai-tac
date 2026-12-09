package pet.mvc.view.depot
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.data.pet.PetSkillData;
   import game.manager.UrlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import pet.mvc.mc.PetSkillToolTip;
   import pet.mvc.mc.SkillSlot;
   import util.ButtonBehavior;
   import util.Globalization;
   
   public class DepotPetInfoPane extends UISprite
   {
      
      public static const SELL_PET:String = "sell_Pet";
      
      public static const GETOUT_PET:String = "getOut_Pet";
      
      public static const CHANGEEGG_PET:String = "changeEgg_Pet";
      
      private var mcList:Array;
      
      private var _paneMC:DepotPetInfoMC;
      
      private var rowNum:uint = 3;
      
      private var lineNum:uint = 5;
      
      private var skills:Array;
      
      private var selectedPos:int;
      
      private var petSkillTip:PetSkillToolTip;
      
      private var natrueSkill:PetSkillData;
      
      public function DepotPetInfoPane()
      {
         super();
         this._paneMC = new DepotPetInfoMC();
         addChild(this._paneMC);
         this.initSkillList();
         this.clearInfo();
         this._paneMC.btn_getOutPet.enabled = false;
         this._paneMC.btn_sell.enabled = false;
         this._paneMC.btn_changeEgg.enabled = false;
         this._paneMC.btn_sell.addEventListener(MouseEvent.CLICK,this.clickSellPet_Handler);
         this._paneMC.btn_getOutPet.addEventListener(MouseEvent.CLICK,this.getOutPet_Handler);
         this._paneMC.btn_getOutPet.setToolTip(Globalization.getString("petSys.69"));
         this._paneMC.btn_changeEgg.addEventListener(MouseEvent.CLICK,this.changeEgg_Handler);
      }
      
      private function changeEgg_Handler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            dispatchEvent(new Event(CHANGEEGG_PET));
         }
      }
      
      private function getOutPet_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(GETOUT_PET));
      }
      
      private function clickSellPet_Handler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            dispatchEvent(new Event(SELL_PET));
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
      }
      
      public function setData(param1:PetData) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         this._paneMC.icon.dispose();
         this._paneMC.addChild(this._paneMC.icon);
         this.mcList[this.selectedPos] && (SkillSlot(this.mcList[this.selectedPos]).filters = []);
         this.selectedPos = 0;
         if(!param1)
         {
            return;
         }
         this._paneMC.btn_getOutPet.enabled = true;
         this._paneMC.btn_sell.enabled = true;
         this._paneMC.btn_changeEgg.enabled = true;
         ButtonBehavior.setBtnStatus(this._paneMC.btn_changeEgg,param1.canChangeEgg);
         this._paneMC.btn_changeEgg.buttonMode = param1.canChangeEgg;
         if(param1)
         {
            this._paneMC.icon.x = 80;
            this._paneMC.icon.y = 158;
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
         this._paneMC.icon.init(int(param1.action_tempID));
         this._paneMC.txt_lv.text = "Lv." + param1.lv;
         var _loc2_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         var _loc3_:int = int(param1.getPetNextGrowNeedValue());
         if(_loc2_)
         {
            _loc6_ = int(param1.expUpgradeID);
            _loc4_ = int(UpgradeManager.instance.getNeedExpBylevel(_loc6_,param1.lv + 1));
         }
         this._paneMC.bar.updateProgressByVal(param1.exp,_loc4_);
         this._paneMC.growBar.updateProgressByVal(param1.grow_up_exp,_loc3_);
         this._paneMC.txt_exp.text = "EXP " + param1.exp + "/" + _loc4_;
         this._paneMC.txt_grow.text = "GR " + param1.grow_up_exp + "/" + _loc3_;
         this._paneMC.txt_petname.text = param1.name;
         this._paneMC.txt_skillPoint.text = param1.know_points.toString();
         this.skills = param1.skillList.sortOn("lv");
         var _loc5_:int = int(this.skills.length);
         this.setSkills(this.skills,_loc5_,param1.maxSkillSlot);
         this.setNatrueSkill(param1.getNatural_skill());
      }
      
      public function clearInfo() : void
      {
         this._paneMC.icon.body && this._paneMC.icon.dispose();
         this._paneMC.txt_lv.text = "";
         this._paneMC.txt_exp.text = "";
         this._paneMC.txt_petname.text = "";
         this._paneMC.txt_skillPoint.text = "";
         this.skills = [];
         this.setSkills(this.skills,0,0);
         this._paneMC.natrueSkill.icon.clear();
         this._paneMC.bar.updateProgressByVal(0.1,1000);
         this._paneMC.growBar.updateProgressByVal(0.1,1000);
         this.natrueSkill = null;
         this._paneMC.btn_getOutPet.enabled = false;
         this._paneMC.btn_sell.enabled = false;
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
         this._paneMC.natrueSkill.setState();
         this._paneMC.natrueSkill.setData(param1);
         this._paneMC.natrueSkill.icon.setData(UrlManager.getPetSkillImgUrl(param1.icon));
      }
      
      private function setSkills(param1:Array, param2:int, param3:int) : void
      {
         var _loc6_:PetSkillData = null;
         var _loc4_:uint = this.mcList.length;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            SkillSlot(this.mcList[_loc5_]).icon.clear();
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
                     SkillSlot(this.mcList[_loc5_]).setData(_loc6_);
                     if(_loc6_.lv != 0)
                     {
                        SkillSlot(this.mcList[_loc5_]).icon.setData(UrlManager.getPetSkillImgUrl(_loc6_.icon));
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

