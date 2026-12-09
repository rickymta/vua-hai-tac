package spirit.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.pet.PetSkillData;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritNatureSkillData;
   import game.manager.UrlManager;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class SpiritDepotPetInfoPane extends UISprite
   {
      
      public static const SELL_PET:String = "sell_Pet";
      
      public static const GETOUT_PET:String = "getOut_Pet";
      
      public static const LOOKAWARD:String = "LOOKAWARD";
      
      private var mcList:Array;
      
      private var _paneMC:SpiritDepotPetInfoMC;
      
      private var rowNum:uint = 3;
      
      private var lineNum:uint = 5;
      
      private var skills:Array;
      
      private var selectedPos:int;
      
      private var petSkillTip:SpiritPetSkillToolTip;
      
      private var natrueSkill:SpiritNatureSkillData;
      
      public function SpiritDepotPetInfoPane()
      {
         super();
         this._paneMC = new SpiritDepotPetInfoMC();
         addChild(this._paneMC);
         this.clearInfo();
         this._paneMC.btn_getOutPet.enabled = false;
         this._paneMC.btn_sell.enabled = false;
         this._paneMC.btn_changeEgg.enabled = false;
         this._paneMC.btn_sell.addEventListener(MouseEvent.CLICK,this.clickSellPet_Handler);
         this._paneMC.btn_getOutPet.addEventListener(MouseEvent.CLICK,this.getOutPet_Handler);
         this._paneMC.btn_getOutPet.setToolTip(Globalization.getString("spirit.10"));
         this._paneMC.btn_changeEgg.addEventListener(MouseEvent.CLICK,this.changeEgg_Handler);
      }
      
      public function get paneMC() : SpiritDepotPetInfoMC
      {
         return this._paneMC;
      }
      
      private function changeEgg_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(LOOKAWARD));
      }
      
      private function getOutPet_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(GETOUT_PET));
      }
      
      private function clickSellPet_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(SELL_PET));
      }
      
      public function getPoint(param1:Sprite, param2:Point) : Point
      {
         param2 = param1.parent.localToGlobal(param2);
         return this.globalToLocal(param2);
      }
      
      private function clickSkill_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:SpiritSkillSlot = param1.currentTarget as SpiritSkillSlot;
         var _loc3_:int = this.selectedPos;
         var _loc4_:int = this.mcList.indexOf(_loc2_);
         var _loc5_:PetSkillData = this.skills[_loc4_];
         if(_loc5_ == null)
         {
            return;
         }
         this.selectedPos = _loc4_;
         SpiritSkillSlot(this.mcList[_loc3_]).filters = [];
         _loc2_.filters = [FilterLib.glow_inner_0xFF9900];
      }
      
      public function setData(param1:SpiritData) : void
      {
         var _loc2_:int = 0;
         var _loc4_:SpiritNatureSkillData = null;
         this._paneMC.icon.dispose();
         this._paneMC.addChild(this._paneMC.icon);
         this.selectedPos = 0;
         if(!param1)
         {
            return;
         }
         this._paneMC.btn_getOutPet.enabled = true;
         this._paneMC.btn_sell.enabled = true;
         this._paneMC.btn_changeEgg.enabled = true;
         if(param1)
         {
            this._paneMC.icon.x = 100;
            this._paneMC.icon.y = 158 + 65;
         }
         this._paneMC.icon.init(int(param1.action_tempID));
         this._paneMC.txt_lv.text = "Lv." + param1.level;
         var _loc3_:int = int(param1.expUpgradeID);
         _loc2_ = int(UpgradeManager.instance.getNeedExpBylevel(_loc3_,param1.level + 1));
         this._paneMC.bar.updateProgressByVal(param1.exp,_loc2_);
         this._paneMC.txt_exp.text = "EXP " + param1.exp + "/" + _loc2_;
         this._paneMC.txt_petname.text = param1.name;
         this._paneMC.setPropLb(param1);
         _loc4_ = new SpiritNatureSkillData({
            "id":param1.natural_skills_id,
            "lv":1
         });
         this.setNatrueSkill(_loc4_);
      }
      
      public function clearInfo() : void
      {
         this._paneMC.icon.body && this._paneMC.icon.dispose();
         this._paneMC.txt_lv.text = "";
         this._paneMC.txt_exp.text = "";
         this._paneMC.txt_petname.text = "";
         this.skills = [];
         this._paneMC.natureSkillIcon.setData(null);
         this._paneMC.bar.updateProgressByVal(0.1,1000);
         this._paneMC.growBar.updateProgressByVal(0.1,1000);
         this.natrueSkill = null;
         this._paneMC.btn_getOutPet.enabled = false;
         this._paneMC.btn_sell.enabled = false;
         this._paneMC.basePropLb.text = "";
         this._paneMC.extraPropLb.text = "";
         this._paneMC.btn_changeEgg.enabled = false;
      }
      
      private function setNatrueSkill(param1:SpiritNatureSkillData) : void
      {
         this.natrueSkill = param1;
         if(param1 == null)
         {
            this._paneMC.natureSkillIcon.visible = false;
            return;
         }
         this._paneMC.natureSkillIcon.visible = true;
         this._paneMC.natureSkillIcon.setState();
         this._paneMC.natureSkillIcon.setData(param1);
         this._paneMC.natureSkillIcon.icon.setData(UrlManager.getPetSkillImgUrl(param1.icon));
      }
      
      private function setSkills(param1:Array, param2:int, param3:int) : void
      {
         var _loc6_:SpiritNatureSkillData = null;
         var _loc4_:uint = this.mcList.length;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            SpiritSkillSlot(this.mcList[_loc5_]).icon.clear();
            _loc6_ = param1[_loc5_];
            if(_loc5_ + 1 > param3)
            {
               SpiritSkillSlot(this.mcList[_loc5_]).visible = false;
            }
            else
            {
               SpiritSkillSlot(this.mcList[_loc5_]).visible = true;
               SpiritSkillSlot(this.mcList[_loc5_]).setState(SpiritSkillSlot.CLOSE);
               if(param2 > _loc5_)
               {
                  SpiritSkillSlot(this.mcList[_loc5_]).setState();
                  if(_loc6_)
                  {
                     SpiritSkillSlot(this.mcList[_loc5_]).setData(_loc6_);
                     if(_loc6_.lv != 0)
                     {
                        SpiritSkillSlot(this.mcList[_loc5_]).icon.setData(UrlManager.getPetSkillImgUrl(_loc6_.icon));
                     }
                  }
               }
            }
            _loc5_++;
         }
      }
   }
}

