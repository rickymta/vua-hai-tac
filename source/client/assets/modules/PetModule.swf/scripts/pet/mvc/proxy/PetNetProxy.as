package pet.mvc.proxy
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.pet.PetData;
   import game.data.pet.PetManager;
   import game.data.pet.PetSkillManager;
   import game.items.ItemManager;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.templates.Template_Fish;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.WindowModel;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PetNetProxy extends Proxy
   {
      
      public static const NAME:String = "pet.mvc.proxy.PetNetProxy";
      
      public function PetNetProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function understandSkill(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_UNDERSTAND_SKILL,this.understandSkillHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_UNDERSTAND_SKILL,new SocketCallback(NetConst.RE_PET_UNDERSTAND_SKILL,[param1]),param1);
      }
      
      private function understandSkillHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:PetData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_UNDERSTAND_SKILL,this.understandSkillHandler);
         if(param1.data == "full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.61"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.data.stat);
            _loc4_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString());
            if(_loc3_ == -1)
            {
               _loc4_.setData(param1.data.petInfo);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("pet.62"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            else if(_loc3_ == 0)
            {
               _loc4_.setData(param1.data.petInfo);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("pet.63"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
            }
            else if(_loc3_ > 0)
            {
               if(!_loc4_.getSkillDataBySKillID(_loc3_))
               {
                  _loc4_.setData(param1.data.petInfo);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("pet.64"),_loc4_.name,_loc4_.getSkillDataBySKillID(_loc3_).name),
                     "textFormat":TextFormatLib.format_0x00FF00_12px
                  });
               }
               else
               {
                  _loc5_ = int(_loc4_.getSkillDataBySKillID(_loc3_).lv);
                  _loc4_.setData(param1.data.petInfo);
                  _loc6_ = _loc4_.getSkillDataBySKillID(_loc3_).lv - _loc5_;
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("pet.65"),_loc4_.getSkillDataBySKillID(_loc3_).name,_loc6_),
                     "textFormat":TextFormatLib.format_0x00FF00_12px
                  });
               }
            }
            sendNotification(NoticeConst.SC_PET_DETAILINFO,_loc2_);
         }
      }
      
      public function resetByEgg(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_RESETBYEGG,this.resetByEggHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_RESETBYEGG,new SocketCallback(NetConst.RE_PET_RESETBYEGG,[param1]),param1);
      }
      
      private function resetByEggHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PetData = null;
         var _loc4_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_RESETBYEGG,this.resetByEggHandler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString());
            for(_loc4_ in param1.data.bag)
            {
               MainData.getInstance().bagData.setGridItem(_loc4_,null);
            }
            _loc3_.setData(param1.data.pet);
            sendNotification(NoticeConst.SC_PET_DETAILINFO,_loc2_);
         }
      }
      
      public function resetByGold(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_RESETBYGOLD,this.resetByGoldHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_RESETBYGOLD,new SocketCallback(NetConst.RE_PET_RESETBYGOLD,[param1]),param1);
      }
      
      private function resetByGoldHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PetData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_RESETBYGOLD,this.resetByGoldHandler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString());
            _loc4_ = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getLvperKnowPoints();
            _loc5_ = Math.floor(_loc3_.lv / _loc4_) * _loc3_.grow_comprehend + 1;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_;
            _loc3_.setData(param1.data.pet);
            sendNotification(NoticeConst.SC_PET_DETAILINFO,_loc2_);
         }
      }
      
      public function unLockSkill(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_UNLOCKSKILL,this.unLockSkillHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_UNLOCKSKILL,new SocketCallback(NetConst.RE_PET_UNLOCKSKILL,[param1,param2]),param1,param2);
      }
      
      private function unLockSkillHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_UNLOCKSKILL,this.unLockSkillHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).unlockSkill(_loc3_);
            sendNotification(NoticeConst.SC_PET_DETAILINFO,_loc2_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("pet.59"),PetSkillManager.instance.getPetSkillByID(String(_loc3_)).@name),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function lockSkill(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_LOCKSKILL,this.lockSkillHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_LOCKSKILL,new SocketCallback(NetConst.RE_PET_LOCKSKILL,[param1,param2]),param1,param2);
      }
      
      private function lockSkillHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_LOCKSKILL,this.lockSkillHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = int(MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).getLockSkillNum());
            _loc5_ = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getLockNeedGoldByLockNum(_loc4_ + 1);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_;
            MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).lockSkill(_loc3_);
            sendNotification(NoticeConst.SC_PET_DETAILINFO,_loc2_);
         }
      }
      
      public function rebornPet(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_REBORN,this.rebornPet_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_REBORN,new SocketCallback(NetConst.RE_PET_REBORN,[param1]),param1);
      }
      
      private function rebornPet_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_REBORN,this.rebornPet_Handler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).train_start_time = int(param1.data.startTime);
            MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).rebornPet(param1.data.skillNum);
            sendNotification(NoticeConst.SC_PET_ADDTO_TRAININGLIST);
            sendNotification(NoticeConst.SC_PET_DETAILINFO,_loc2_);
         }
      }
      
      public function equipPet(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_EQUIP,this.equipPet_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_EQUIP,new SocketCallback(NetConst.RE_PET_EQUIP,[param1]),param1);
      }
      
      private function equipPet_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc5_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_EQUIP,this.equipPet_Handler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = StringUtil.substitute(Globalization.getString("pet.39"),MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).name);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            _loc4_ = {
               "preEquip":MainData.getInstance().petGroupData.cur_pet,
               "equip":_loc2_
            };
            MainData.getInstance().petGroupData.cur_pet = _loc2_;
            _loc5_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString());
            _loc5_.isfollow = true;
            sendNotification(NoticeConst.SC_PET_STATECHANGE,_loc4_);
         }
      }
      
      public function unequipPet(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_UNEQUIP,this.unequipPet_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_UNEQUIP,new SocketCallback(NetConst.RE_PET_UNEQUIP,[param1]),param1);
      }
      
      private function unequipPet_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_UNEQUIP,this.unequipPet_Handler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = StringUtil.substitute(Globalization.getString("pet.40"),MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).name);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            MainData.getInstance().petGroupData.cur_pet = 0;
            sendNotification(NoticeConst.SC_PET_STATECHANGE,{"preEquip":_loc2_});
         }
      }
      
      public function sellPet(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_SELL,this.sellPet_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_SELL,new SocketCallback(NetConst.RE_PET_SELL,[param1]),param1);
      }
      
      private function sellPet_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_SELL,this.sellPet_Handler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString());
            MainData.getInstance().petGroupData.removePet(_loc3_);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc3_.base_sellValue;
            if(_loc3_.train_start_time != 0)
            {
               sendNotification(NoticeConst.SC_PET_REMOVE_TRAININGLIST);
            }
            if(MainData.getInstance().petGroupData.cur_pet == _loc2_)
            {
               MainData.getInstance().petGroupData.cur_pet = 0;
            }
            sendNotification(NoticeConst.SC_PET_SELLPET,_loc3_);
         }
      }
      
      public function trainingPet(param1:int) : void
      {
         if(MainData.getInstance().petGroupData.getPetDataByPetID(param1.toString()).train_start_time > 0)
         {
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_TRAIN,this.trainingPet_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_TRAIN,new SocketCallback(NetConst.RE_PET_TRAIN,[param1]),param1);
      }
      
      private function trainingPet_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_TRAIN,this.trainingPet_Handler);
         if(param1.data != "error")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).train_start_time = int(param1.data);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.48"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.SC_PET_ADDTO_TRAININGLIST);
         }
      }
      
      public function openPetSlot() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_OPENPETSLOT,this.openPetSlot_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_OPENPETSLOT,new SocketCallback(NetConst.RE_PET_OPENPETSLOT));
      }
      
      private function openPetSlot_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:PetDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_OPENPETSLOT,this.openPetSlot_Handler);
         if(param1.data == "ok")
         {
            _loc2_ = PetDataProxy(facade.retrieveProxy(PetDataProxy.NAME));
            MainData.getInstance().petGroupData.pet_slots = MainData.getInstance().petGroupData.pet_slots + 1;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_.getPetOpenTrainNeedGold(MainData.getInstance().petGroupData.pet_slots);
            sendNotification(NoticeConst.SC_PET_OPENSLOT);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.57"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function stopTrain(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_STOPTRAIN,this.stopTraining_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_STOPTRAIN,new SocketCallback(NetConst.RE_PET_STOPTRAIN,[param1]),param1);
      }
      
      private function stopTraining_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_STOPTRAIN,this.stopTraining_Handler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).train_start_time = 0;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.49"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.SC_PET_REMOVE_TRAININGLIST);
         }
      }
      
      public function rapid(param1:int) : void
      {
         var _loc2_:PetDataProxy = PetDataProxy(facade.retrieveProxy(PetDataProxy.NAME));
         if(!_loc2_.canRapid())
         {
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_RapidCD_Pet))
            {
               this.clearCD(param1);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("pet.41"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            return;
         }
         if(!_loc2_.hasEnoughExperence())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.44"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc2_.getPetLv(param1) >= _loc2_.getUserHeroLv())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.42"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!_loc2_.isTraining(param1.toString()))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_RAPID,this.rapid_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_RAPID,new SocketCallback(NetConst.RE_PET_RAPID,[param1]),param1);
      }
      
      private function rapid_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PetDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_RAPID,this.rapid_Handler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.66"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = PetDataProxy(facade.retrieveProxy(PetDataProxy.NAME));
            _loc3_.addCDTime();
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - _loc3_.getRapidNeedExperence();
            MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).exp = MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).exp + _loc3_.getRapidGetExp();
            sendNotification(NoticeConst.SC_PET_RAPID,_loc2_);
         }
      }
      
      public function rapidByGold(param1:int) : void
      {
         var _loc2_:PetDataProxy = PetDataProxy(facade.retrieveProxy(PetDataProxy.NAME));
         if(!_loc2_.hasEnoughGold())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.43"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc2_.getPetLv(param1) >= _loc2_.getUserHeroLv())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.42"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!_loc2_.isTraining(param1.toString()))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_RAPIDBYGOLD,this.rapidByGold_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_RAPIDBYGOLD,new SocketCallback(NetConst.RE_PET_RAPIDBYGOLD,[param1]),param1);
      }
      
      private function rapidByGold_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PetDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_RAPIDBYGOLD,this.rapidByGold_Handler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.66"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = PetDataProxy(facade.retrieveProxy(PetDataProxy.NAME));
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_.getRapidByGoldNeedGold();
            MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).exp = MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_.toString()).exp + _loc3_.getRapidGetExp() * 10;
            MainData.getInstance().petGroupData.rapid_times = MainData.getInstance().petGroupData.rapid_times + 1;
            sendNotification(NoticeConst.SC_PET_RAPID,_loc2_);
         }
      }
      
      public function clearCD(param1:int = 0) : void
      {
         var proxy:PetDataProxy = null;
         var confirmClearCD:Function = null;
         var petID:int = param1;
         confirmClearCD = function():void
         {
            if(proxy.removeCDNeedGold() > MainData.getInstance().userData.gold_num)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("pet.43"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_CLEARCDBYGOLD,clearCDByGold_Handler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_CLEARCD,new SocketCallback(NetConst.RE_PET_CLEARCDBYGOLD,[petID]));
         };
         proxy = PetDataProxy(facade.retrieveProxy(PetDataProxy.NAME));
         var needGold:int = proxy.removeCDNeedGold();
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_RapidCD_Pet))
         {
            confirmClearCD();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("pet.45"),needGold),confirmClearCD,null,0,true);
      }
      
      private function clearCDByGold_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:PetDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_CLEARCDBYGOLD,this.clearCDByGold_Handler);
         if(param1.data != "err")
         {
            _loc2_ = PetDataProxy(facade.retrieveProxy(PetDataProxy.NAME));
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
            MainData.getInstance().petGroupData.cd_status = "F";
            MainData.getInstance().petGroupData.cd_time = 0;
            if(param1.callbackParames[0])
            {
               this.rapid(param1.callbackParames[0]);
            }
         }
      }
      
      public function refreshQualifications(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_FRESHQUALITY,this.freshQualityHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_FRESHQUALITY,new SocketCallback(NetConst.RE_PET_FRESHQUALITY,[param1,param2]),param1,param2);
      }
      
      private function freshQualityHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:PetData = null;
         var _loc4_:WindowModel = null;
         var _loc5_:Point = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_FRESHQUALITY,this.freshQualityHandler);
         if(param1.data.hasOwnProperty("bagInfo"))
         {
            for(_loc2_ in param1.data.bagInfo)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(param1.data.bagInfo[_loc2_]));
            }
         }
         if(param1.data.hasOwnProperty("qualifications"))
         {
            _loc3_ = MainData.getInstance().petGroupData.getPetDataByPetID(param1.callbackParames[0]);
            _loc3_.qualifications = param1.data.qualifications;
            if(!_loc3_.isFreshing())
            {
               _loc4_ = PopUpCenter.getWinByName(ModuleName.module_PetInfoWin);
               _loc5_ = new Point(_loc4_.x + 100,_loc4_.y + 130);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("petSys.54"),_loc3_.name),
                  "textFormat":TextFormatLib.format_0x00FF00_14px,
                  "point":_loc5_
               });
            }
         }
         sendNotification(NoticeConst.SC_PET_REFRESHQUALIFICATIONS,param1.callbackParames[1]);
      }
      
      public function commitFresh(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_COMMITREFRESH,this.commitFreshHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_COMMITREFRESH,new SocketCallback(NetConst.RE_PET_COMMITREFRESH,[param1]),param1);
      }
      
      private function commitFreshHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_COMMITREFRESH,this.commitFreshHandler);
         if(param1.data == "ok")
         {
            MainData.getInstance().petGroupData.getPetDataByPetID(param1.callbackParames[0]).commitFreshData();
            if(MainData.getInstance().petGroupData.cur_pet == param1.callbackParames[0])
            {
               sendNotification(NoticeConst.SC_PET_COMMITREFRESH);
            }
            sendNotification(NoticeConst.SC_PET_COMMITREFRESHUPDATE);
         }
      }
      
      public function rollBackFresh(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_ROLLBACKREFRESH,this.rollBackHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_ROLLBACKREFRESH,new SocketCallback(NetConst.RE_PET_ROLLBACKREFRESH,[param1]),param1);
      }
      
      private function rollBackHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_ROLLBACKREFRESH,this.rollBackHandler);
         if(param1.data == "ok")
         {
            MainData.getInstance().petGroupData.getPetDataByPetID(param1.callbackParames[0]).rollBackFresh();
            sendNotification(NoticeConst.SC_PET_ROLLBACKREFRESH);
         }
      }
      
      public function growUpPet(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_EVOLUTION,this.growUpPetHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_EVOLUTION,new SocketCallback(NetConst.RE_PET_EVOLUTION,[param1]),param1);
      }
      
      private function growUpPetHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:PetData = null;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_EVOLUTION,this.growUpPetHandler);
         if(param1.data == "ok")
         {
            _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(param1.callbackParames[0]);
            _loc3_ = int(_loc2_.base_comprehend);
            _loc2_.grow_up_exp -= _loc2_.getPetNextGrowNeedValue();
            _loc2_.grow_up_lv += 1;
            _loc2_.updateBaseData(PetManager.instance.getPetBaseData(_loc2_.getPetGrowedPetID().toString()));
            _loc2_.know_points += _loc2_.base_comprehend - _loc3_;
            sendNotification(NoticeConst.SC_PET_EVOLUTION,param1.callbackParames[0]);
            if(int(_loc2_.id) == MainData.getInstance().petGroupData.cur_pet)
            {
               sendNotification(NoticeConst.SC_PETQUALITYCHANGE_FRESHHEROINFO);
            }
         }
      }
      
      public function feedPetOnce(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_FEEDONCE,this.feedPetOnceHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_FEEDONCE,new SocketCallback(NetConst.RE_PET_FEEDONCE,[param1,param2]),param1,param2);
      }
      
      private function feedPetOnceHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:PetData = null;
         var _loc3_:Template_Fish = null;
         var _loc4_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_FEEDONCE,this.feedPetOnceHandler);
         if(param1.data != "err")
         {
            _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(param1.callbackParames[0]);
            _loc3_ = Template_Fish(ItemManager.getInstance().getItemTemplate(param1.callbackParames[1]));
            _loc2_.grow_up_exp += _loc3_.feedGetValue;
            for(_loc4_ in param1.data)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc4_),ItemFactory.creatItem(param1.data[_loc4_]));
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("petSys.29"),_loc3_.feedGetValue),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_PET_FEED_Once,param1.callbackParames);
         }
      }
      
      public function feedPetAll(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_FEEDALL,this.feedPetAllHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_FEEDALL,new SocketCallback(NetConst.RE_PET_FEEDALL,[param1]),param1);
      }
      
      private function feedPetAllHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:PetData = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_FEEDALL,this.feedPetAllHandler);
         if(param1.data != "err")
         {
            _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(param1.callbackParames[0]);
            _loc3_ = param1.data.exp - _loc2_.grow_up_exp;
            _loc2_.grow_up_exp = param1.data.exp;
            for(_loc4_ in param1.data.bagInfo)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc4_),ItemFactory.creatItem(param1.data.bagInfo[_loc4_]));
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("petSys.29"),_loc3_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_PET_FEED_ALL,param1.callbackParames[0]);
         }
      }
      
      public function addPetToDepot(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_PUTINWAREHOUSE,this.putInDepotHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_PUTINWAREHOUSE,new SocketCallback(NetConst.RE_PET_PUTINWAREHOUSE,[param1]),param1);
      }
      
      private function putInDepotHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_PUTINWAREHOUSE,this.putInDepotHandler);
         if(param1.data == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            _loc3_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_);
            _loc3_.in_warehouse = true;
            _loc3_.train_start_time = 0;
            sendNotification(NoticeConst.SC_PET_PUTINDEPOT,_loc2_);
         }
      }
      
      public function getPetOutDepot(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_GETOUTWAREHOUSE,this.getOutDepotHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_GETOUTWAREHOUSE,new SocketCallback(NetConst.RE_PET_GETOUTWAREHOUSE,[param1]),param1);
      }
      
      private function getOutDepotHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_GETOUTWAREHOUSE,this.getOutDepotHandler);
         if(param1.data == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            _loc3_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc2_);
            _loc3_.in_warehouse = false;
            sendNotification(NoticeConst.SC_PET_GETOUTDEPOT,_loc3_);
         }
      }
      
      public function openPetDepotSlot() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_OPENWAREHOUSESLOT,this.openDepotSlotHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_OPENWAREHOUSESLOT,new SocketCallback(NetConst.RE_PET_OPENWAREHOUSESLOT));
      }
      
      private function openDepotSlotHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:PetDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_OPENWAREHOUSESLOT,this.openDepotSlotHandler);
         if(param1.data == "ok")
         {
            _loc2_ = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_.getOpenDepotSlotNeedGold();
            MainData.getInstance().petGroupData.warehouse_slots = MainData.getInstance().petGroupData.warehouse_slots + 1;
            sendNotification(NoticeConst.SC_PET_OPENWAREHOUSESLOT);
         }
      }
      
      public function petHighQuality(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PETADVANCETRANSFER,this.petHighQualityInheritHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PETADVANCETRANSFER,new SocketCallback(NetConst.RE_PETADVANCETRANSFER,[param1[0],param1[1]]),param1[0],param1[1]);
      }
      
      private function petHighQualityInheritHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Vector.<GridItem> = null;
         var _loc3_:String = null;
         var _loc4_:PetData = null;
         var _loc5_:PetData = null;
         var _loc6_:PetData = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:PetData = null;
         var _loc10_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PETADVANCETRANSFER,this.petHighQualityInheritHandler);
         if(param1.data.hasOwnProperty("bag"))
         {
            _loc2_ = new Vector.<GridItem>();
            for(_loc3_ in param1.data.bag)
            {
               _loc2_.push(new GridItem(int(_loc3_),ItemFactory.creatItem(param1.data.bag[_loc3_])));
            }
            MainData.getInstance().bagData.setGridItems(_loc2_);
         }
         if(param1.data.ret == "ok")
         {
            _loc4_ = MainData.getInstance().petGroupData.getPetDataByPetID(param1.data.petsource.id);
            MainData.getInstance().petGroupData.removePet(_loc4_);
            _loc5_ = PetManager.instance.getPetDataByTempID(param1.data.petsource.tid);
            _loc5_.setData(param1.data.petsource);
            MainData.getInstance().petGroupData.addPet(_loc5_);
            _loc6_ = MainData.getInstance().petGroupData.getPetDataByPetID(param1.data.pettarget.id);
            _loc6_.setData(param1.data.pettarget);
            _loc7_ = int(param1.callbackParames[0]);
            _loc8_ = int(param1.callbackParames[1]);
            _loc9_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc7_.toString());
            _loc10_ = int(MainData.getInstance().petGroupData.cur_pet);
            if(_loc8_ == _loc10_)
            {
               sendNotification(NoticeConst.SC_PETQUALITYCHANGE_FRESHHEROINFO);
            }
            sendNotification(NoticeConst.SC_HIGHQUALITYPET,[_loc7_,_loc8_]);
         }
      }
      
      public function petQualityInherit(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_HERITAGEQUALITY,this.petQualityInheritHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_HERITAGEQUALITY,new SocketCallback(NetConst.RE_PET_HERITAGEQUALITY,[param1,param2,param3]),param1,param2,param3);
      }
      
      private function petQualityInheritHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Vector.<GridItem> = null;
         var _loc3_:String = null;
         var _loc4_:PetData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:PetData = null;
         var _loc8_:int = 0;
         var _loc9_:CabinRoomProxy = null;
         var _loc10_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_HERITAGEQUALITY,this.petQualityInheritHandler);
         if(param1.data.hasOwnProperty("bag"))
         {
            _loc2_ = new Vector.<GridItem>();
            for(_loc3_ in param1.data.bag)
            {
               _loc2_.push(new GridItem(int(_loc3_),ItemFactory.creatItem(param1.data.bag[_loc3_])));
            }
            MainData.getInstance().bagData.setGridItems(_loc2_);
         }
         if(param1.data.hasOwnProperty("pet"))
         {
            _loc4_ = MainData.getInstance().petGroupData.getPetDataByPetID(param1.data.pet.id);
            _loc4_.setData(param1.data.pet);
         }
         if(param1.data.ret == "ok")
         {
            _loc5_ = int(param1.callbackParames[0]);
            _loc6_ = int(param1.callbackParames[1]);
            _loc7_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc5_.toString());
            if(param1.callbackParames[2] == 0)
            {
               _loc9_ = facade.retrieveProxy(CabinRoomProxy.NAME) as CabinRoomProxy;
               _loc10_ = _loc9_.getPetHeritageNeedGold(_loc7_.transfer_times);
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc10_;
            }
            _loc8_ = int(MainData.getInstance().petGroupData.cur_pet);
            if(_loc6_ == _loc8_)
            {
               sendNotification(NoticeConst.SC_PETQUALITYCHANGE_FRESHHEROINFO);
            }
            _loc7_.transfer_times += 1;
            sendNotification(NoticeConst.SC_PET_HERITAGEQUALITY,_loc6_);
         }
      }
      
      private function updateQuality(param1:PetData, param2:int, param3:int, param4:int, param5:int) : void
      {
         param1.pow_cur += param2;
         param1.sen_cur += param3;
         param1.int_cur += param4;
         param1.phy_cur += param5;
         param1.pow_cur = param1.pow_cur < 0 ? 0 : int(param1.pow_cur);
         param1.sen_cur = param1.sen_cur < 0 ? 0 : int(param1.sen_cur);
         param1.int_cur = param1.int_cur < 0 ? 0 : int(param1.int_cur);
         param1.phy_cur = param1.phy_cur < 0 ? 0 : int(param1.phy_cur);
         var _loc6_:int = int(param1.getPetMaxQualityInfoByType(PetData.Q_POW));
         var _loc7_:int = int(param1.getPetMaxQualityInfoByType(PetData.Q_SEN));
         var _loc8_:int = int(param1.getPetMaxQualityInfoByType(PetData.Q_INT));
         var _loc9_:int = int(param1.getPetMaxQualityInfoByType(PetData.Q_PHY));
         param1.pow_cur = param1.pow_cur > _loc6_ ? _loc6_ : int(param1.pow_cur);
         param1.sen_cur = param1.sen_cur > _loc7_ ? _loc7_ : int(param1.sen_cur);
         param1.int_cur = param1.int_cur > _loc8_ ? _loc8_ : int(param1.int_cur);
         param1.phy_cur = param1.phy_cur > _loc9_ ? _loc9_ : int(param1.phy_cur);
      }
      
      public function petchangeEgg(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_DEGENERATETOEGG,this.petchangeEggHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_DEGENERATETOEGG,new SocketCallback(NetConst.RE_PET_DEGENERATETOEGG,[param1]),param1);
      }
      
      private function petchangeEggHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_DEGENERATETOEGG,this.petchangeEggHandler);
         if(param1.data != "err")
         {
            for(_loc2_ in param1.data)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(param1.data[_loc2_]));
            }
            _loc3_ = param1.callbackParames[0];
            _loc4_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc3_);
            MainData.getInstance().petGroupData.removePet(_loc4_);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_.costGold;
            sendNotification(NoticeConst.SC_PET_PUTINDEPOT,_loc3_);
            if(MainData.getInstance().petGroupData.cur_pet == int(_loc3_))
            {
               MainData.getInstance().petGroupData.cur_pet = 0;
            }
            sendNotification(NoticeConst.SC_PET_SELLPET,_loc4_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.122"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function petNatureSkillUp(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_UPTALENTSKILL,this.petNatureSkillUpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_UPTALENTSKILL,new SocketCallback(NetConst.RE_PET_UPTALENTSKILL,[param1]),param1);
      }
      
      private function petNatureSkillUpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:PetData = null;
         var _loc5_:XML = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_UPTALENTSKILL,this.petNatureSkillUpHandler);
         if(param1.data != "err")
         {
            for(_loc2_ in param1.data.bag)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(param1.data.bag[_loc2_]));
            }
            _loc3_ = param1.callbackParames[0];
            _loc4_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc3_);
            if(param1.data.ret == "ok")
            {
               _loc4_.talent_lv += 1;
               _loc4_.talent_lose_times = 0;
               _loc5_ = XmlManager.pet_skill_up[_loc4_.petModel];
               _loc4_.getNatural_skill().setInfo(PetSkillManager.instance.getPetSkillByID(_loc5_.attribute("idLevel_" + _loc4_.talent_lv)));
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Globalization.284"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            else
            {
               _loc4_.talent_lose_times += 1;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Globalization.283"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            sendNotification(NoticeConst.SC_PET_NATURESKILL_UP,_loc3_);
         }
      }
      
      public function skillPoint(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PETADDPETSKILL,this.petAddSkillHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PETADDPETSKILL,new SocketCallback(NetConst.RE_PETADDPETSKILL),param1.petId,param1.itemID,param1.useNum);
      }
      
      private function petAddSkillHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PETADDPETSKILL,this.petAddSkillHandler);
         if(param1.data != "err")
         {
            for(_loc2_ in param1.data.baginfo)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(param1.data.baginfo[_loc2_]));
            }
         }
         MainData.getInstance().petGroupData.getPetDataByPetID(param1.data.petInfo.id).know_points = param1.data.petInfo.know_points;
         sendNotification(NoticeConst.SC_PET_SKILL_POINT,param1.data.petInfo.id);
      }
      
      public function petDeputNatureSkillUp(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PETDEPUT_UPTALENTSKILL,this.petDeputNatureSkillUpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PETDEPUT_UPTALENTSKILL,new SocketCallback(NetConst.RE_PETDEPUT_UPTALENTSKILL,[param1]),param1);
      }
      
      private function petDeputNatureSkillUpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:PetData = null;
         var _loc5_:XML = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PETDEPUT_UPTALENTSKILL,this.petDeputNatureSkillUpHandler);
         if(param1.data != "err")
         {
            for(_loc2_ in param1.data.bag)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(param1.data.bag[_loc2_]));
            }
            _loc3_ = param1.callbackParames[0];
            _loc4_ = MainData.getInstance().petDeputyData.getPetDataByPetID(_loc3_);
            if(param1.data.ret == "ok")
            {
               _loc4_.talent_lv += 1;
               _loc4_.talent_lose_times = 0;
               _loc5_ = XmlManager.pet_skill_up[_loc4_.petModel];
               _loc4_.getNatural_skill().setInfo(PetSkillManager.instance.getPetSkillByID(_loc5_.attribute("idLevel_" + _loc4_.talent_lv)));
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Globalization.284"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            else
            {
               _loc4_.talent_lose_times += 1;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Globalization.283"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            sendNotification(NoticeConst.SC_PETDEPUT_NATURESKILL_UP,_loc3_);
         }
      }
   }
}

