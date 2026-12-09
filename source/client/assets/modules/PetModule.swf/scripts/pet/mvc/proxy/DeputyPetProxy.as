package pet.mvc.proxy
{
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.data.pet.PetManager;
   import game.data.pet.PetSkillManager;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class DeputyPetProxy extends Proxy
   {
      
      public static const NAME:String = "DeputyPetProxy";
      
      private var _uid:int;
      
      private var _cd_time:int;
      
      private var _cd_status:String;
      
      private var _pet_slots:int;
      
      private var _cur_pet:int;
      
      private var _va_pet_info:Object;
      
      private var _petBornList:Array = [];
      
      private var _status:int;
      
      private var _warehouse_slots:int;
      
      private var _curPet:PetData;
      
      private var _cd_top:int;
      
      private var _lock:Array;
      
      public function DeputyPetProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function lockSkill(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BORN_LOCKSKILL,this.lockSkillHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BORN_LOCKSKILL,new SocketCallback(NetConst.RE_BORN_LOCKSKILL,[param1,param2]),param1,param2);
      }
      
      private function lockSkillHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BORN_LOCKSKILL,this.lockSkillHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = int(MainData.getInstance().petDeputyData.getPetDataByPetID(_loc2_.toString()).getLockSkillNum());
            _loc5_ = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getLockNeedGoldByLockNum(_loc4_ + 1);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_;
            MainData.getInstance().petDeputyData.getPetDataByPetID(_loc2_.toString()).lockSkill(_loc3_);
            sendNotification(NoticeConst.SC_UPDATE_PETINFO,_loc2_);
         }
      }
      
      public function unLockSkill(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BORN_UNLOCKSKILL,this.unLockSkillHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BORN_UNLOCKSKILL,new SocketCallback(NetConst.RE_BORN_UNLOCKSKILL,[param1,param2]),param1,param2);
      }
      
      private function unLockSkillHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BORN_UNLOCKSKILL,this.unLockSkillHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            MainData.getInstance().petDeputyData.getPetDataByPetID(_loc2_.toString()).unlockSkill(_loc3_);
            sendNotification(NoticeConst.SC_UPDATE_PETINFO,_loc2_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("pet.59"),PetSkillManager.instance.getPetSkillByID(String(_loc3_)).@name),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function understandSkill(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BORN_UNDERSTAND,this.understandSkillHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BORN_UNDERSTAND,new SocketCallback(NetConst.RE_BORN_UNDERSTAND,[param1]),param1);
      }
      
      private function understandSkillHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:PetData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BORN_UNDERSTAND,this.understandSkillHandler);
         if(param1.data == "full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("deputyPet.50"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.data.stat);
            _loc4_ = MainData.getInstance().petDeputyData.getPetDataByPetID(_loc2_.toString());
            if(_loc3_ == -1)
            {
               _loc4_.setData(param1.data.pet);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("pet.62"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            else if(_loc3_ == 0)
            {
               _loc4_.setData(param1.data.pet);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("pet.63"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
            }
            else if(_loc3_ > 0)
            {
               if(!_loc4_.getSkillDataBySKillID(_loc3_))
               {
                  _loc4_.setData(param1.data.pet);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("pet.64"),_loc4_.name,_loc4_.getSkillDataBySKillID(_loc3_).name),
                     "textFormat":TextFormatLib.format_0x00FF00_12px
                  });
               }
               else
               {
                  _loc5_ = int(_loc4_.getSkillDataBySKillID(_loc3_).lv);
                  _loc4_.setData(param1.data.pet);
                  _loc6_ = _loc4_.getSkillDataBySKillID(_loc3_).lv - _loc5_;
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("pet.65"),_loc4_.getSkillDataBySKillID(_loc3_).name,_loc6_),
                     "textFormat":TextFormatLib.format_0x00FF00_12px
                  });
               }
            }
            sendNotification(NoticeConst.SC_UPDATE_PETINFO,_loc2_);
         }
      }
      
      public function resetByGold(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BORN_RESET,this.resetByGoldHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BORN_RESET,new SocketCallback(NetConst.RE_BORN_RESET,[param1]),param1);
      }
      
      private function resetByGoldHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PetData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BORN_RESET,this.resetByGoldHandler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().petDeputyData.getPetDataByPetID(_loc2_.toString());
            _loc4_ = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getLvperKnowPoints();
            _loc5_ = Math.floor(_loc3_.lv / _loc4_) * _loc3_.grow_comprehend + 1;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_;
            _loc3_.setData(param1.data);
            sendNotification(NoticeConst.SC_UPDATE_PETINFO,_loc2_);
         }
      }
      
      public function rebornPet(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BORN_RESET,this.rebornPet_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BORN_RESET,new SocketCallback(NetConst.RE_BORN_RESET,[param1]),param1);
      }
      
      private function rebornPet_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BORN_RESET,this.rebornPet_Handler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().petDeputyData.getPetDataByPetID(_loc2_.toString()).train_start_time = int(param1.data);
            MainData.getInstance().petDeputyData.getPetDataByPetID(_loc2_.toString()).rebornPet();
            sendNotification(NoticeConst.SC_UPDATE_PETINFOSKILL,_loc2_);
         }
      }
      
      public function refreshQualifications(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BORN_FRESHQUALITY,this.freshQualityHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BORN_FRESHQUALITY,new SocketCallback(NetConst.RE_BORN_FRESHQUALITY,[param1,param2]),param1,param2);
      }
      
      private function freshQualityHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BORN_FRESHQUALITY,this.freshQualityHandler);
         if(param1.data.hasOwnProperty("bagInfo"))
         {
            for(_loc2_ in param1.data.bagInfo)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(param1.data.bagInfo[_loc2_]));
            }
         }
         if(param1.data.hasOwnProperty("qualifications"))
         {
            _loc3_ = MainData.getInstance().petDeputyData.getPetDataByPetID(param1.callbackParames[0]);
            _loc3_.qualifications = param1.data.qualifications;
            if(!_loc3_.isFreshing())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("petSys.54"),_loc3_.name),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
         sendNotification(NoticeConst.SC_REFRESHQUALIFICATIONS,param1.callbackParames[1]);
      }
      
      public function rollBackFresh(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ROLLBACKREFRESH,this.rollBackHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ROLLBACKREFRESH,new SocketCallback(NetConst.RE_ROLLBACKREFRESH,[param1]),param1);
      }
      
      private function rollBackHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ROLLBACKREFRESH,this.rollBackHandler);
         if(param1.data == "ok")
         {
            MainData.getInstance().petDeputyData.getPetDataByPetID(param1.callbackParames[0]).rollBackFresh();
            sendNotification(NoticeConst.SC_ROLLBACKREFRESH);
         }
      }
      
      public function commitFresh(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COMMITREFRESH,this.commitFreshHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COMMITREFRESH,new SocketCallback(NetConst.RE_COMMITREFRESH,[param1]),param1);
      }
      
      private function commitFreshHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COMMITREFRESH,this.commitFreshHandler);
         if(param1.data == "ok")
         {
            _loc2_ = MainData.getInstance().petDeputyData.getPetDataByPetID(param1.callbackParames[0]);
            _loc2_.commitFreshData();
            if(MainData.getInstance().petDeputyData.cur_pet == param1.callbackParames[0])
            {
               sendNotification(NoticeConst.SC_COMMITREFRESH);
            }
            sendNotification(NoticeConst.SC_COMMITREFRESHDUPET);
         }
      }
      
      public function equePet(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPET_EQUIPPET,this.equipHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPET_EQUIPPET,new SocketCallback(NetConst.RE_COPET_EQUIPPET,[param1]),param1);
      }
      
      private function equipHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPET_EQUIPPET,this.equipHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().petDeputyData.cur_pet = _loc2_;
            _loc3_ = MainData.getInstance().petDeputyData.getPetDataByPetID(_loc2_.toString());
            _loc3_.isfollow = true;
            sendNotification(NoticeConst.SC_EQUIP_FUPET,_loc2_);
            sendNotification(NoticeConst.SC_EQUIPPET_CHANGEFIGHT);
         }
      }
      
      public function unEquePet() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPET_UNEQUIP,this.unEquipHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPET_UNEQUIP,new SocketCallback(NetConst.RE_COPET_UNEQUIP));
      }
      
      private function unEquipHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPET_UNEQUIP,this.unEquipHandler);
         if(param1.error == "ok")
         {
            MainData.getInstance().petDeputyData.cur_pet = 0;
            sendNotification(NoticeConst.SC_UNEQUIPPET);
            sendNotification(NoticeConst.SC_EQUIPPET_CHANGEFIGHT);
         }
      }
      
      public function openSlot(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OPEN_PETSLOT,this.openSlotHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OPEN_PETSLOT,new SocketCallback(NetConst.RE_OPEN_PETSLOT,[param1]));
      }
      
      private function openSlotHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:PetDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OPEN_PETSLOT,this.openSlotHandler);
         if(param1.data == "ok")
         {
            _loc2_ = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
            MainData.getInstance().petDeputyData.pet_slots = MainData.getInstance().petDeputyData.pet_slots + 1;
            sendNotification(NoticeConst.SC_OPENWAREHOUSESLOT);
         }
      }
      
      public function protecePet(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PROTECT_FUPET,this.protectHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PROTECT_FUPET,new SocketCallback(NetConst.RE_PROTECT_FUPET,[param1]),param1);
      }
      
      private function protectHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PROTECT_FUPET,this.protectHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            sendNotification(NoticeConst.SC_PROTECT_FUPET,_loc2_);
         }
      }
      
      public function sellPet(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SELL_FUPET,this.sellPetHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SELL_FUPET,new SocketCallback(NetConst.RE_SELL_FUPET,[param1]),param1[0]);
      }
      
      private function sellPetHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SELL_FUPET,this.sellPetHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0][0]);
            _loc3_ = int(param1.callbackParames[0][1]);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc3_;
            _loc4_ = 0;
            while(_loc4_ < MainData.getInstance().petDeputyData.petList.length)
            {
               if(int(PetData(MainData.getInstance().petDeputyData.petList[_loc4_]).id) == _loc2_)
               {
                  MainData.getInstance().petDeputyData.petList.splice(_loc4_,1);
               }
               _loc4_++;
            }
            sendNotification(NoticeConst.SC_SELL_FUPET);
         }
      }
      
      public function unProtect(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNPROTECT_FUPET,this.unProtectHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNPROTECT_FUPET,new SocketCallback(NetConst.RE_UNPROTECT_FUPET,[param1]),param1);
      }
      
      private function unProtectHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UNPROTECT_FUPET,this.unProtectHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            sendNotification(NoticeConst.SC_UNPROTECT_FUPET,_loc2_);
         }
      }
      
      public function swallowAll(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_SWALLOWALL,this.swallowAllHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_SWALLOWALL,new SocketCallback(NetConst.RE_PET_SWALLOWALL,[param1]),param1);
      }
      
      private function swallowAllHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_SWALLOWALL,this.swallowAllHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            sendNotification(NoticeConst.SC_SWALLOWALL,_loc2_);
         }
      }
      
      public function clearCD(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CLEARCD_PET,this.clearCDHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CLEARCD_PET,new SocketCallback(NetConst.RE_CLEARCD_PET,[param1]));
      }
      
      private function clearCDHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CLEARCD_PET,this.clearCDHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0][0]);
            _loc3_ = int(param1.callbackParames[0][1]);
            _loc4_ = int(param1.callbackParames[0][2]);
            MainData.getInstance().petDeputyData.cd_time = TimeManager.getInstance().getTime() / 1000;
            MainData.getInstance().petDeputyData.cd_status = "F";
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            sendNotification(NoticeConst.SC_CLEARCDTIME);
         }
      }
      
      public function swallowPet(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPET_SWALLOW,this.swallowHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPET_SWALLOW,new SocketCallback(NetConst.RE_COPET_SWALLOW,[param1]),param1[0].id,param1[1].id);
      }
      
      private function swallowHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPET_SWALLOW,this.swallowHandler);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_SELFSWALLOWALL,param1.callbackParames[0]);
         }
      }
      
      public function petBorn(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_MAKE_BORN,this.bornPet);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_MAKE_BORN,new SocketCallback(NetConst.RE_PET_MAKE_BORN,[param1[2]]),param1[0],param1[1],1);
      }
      
      private function bornPet(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:* = undefined;
         var _loc4_:PetData = null;
         if(param1.error == "ok")
         {
            _loc2_ = [];
            for(_loc3_ in param1.data.va_pet_info)
            {
               if(!MainData.getInstance().petDeputyData.checkHasPet(param1.data.va_pet_info[_loc3_].id))
               {
                  _loc2_.push(param1.data.va_pet_info[_loc3_]);
                  _loc4_ = PetManager.instance.getPetDataByTempID(param1.data.va_pet_info[_loc3_].tid);
                  _loc4_.setData(param1.data.va_pet_info[_loc3_]);
                  MainData.getInstance().petDeputyData.addPet(_loc4_);
                  MainData.getInstance().petDeputyData.cd_status = param1.data.cd_status;
                  MainData.getInstance().petDeputyData.cd_time = param1.data.cd_time;
               }
            }
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - param1.callbackParames[0];
            sendNotification(NoticeConst.SC_PET_BORN,_loc2_);
         }
      }
      
      public function petTenBorn(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PETTEN_BORN,this.bornTenPet);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PETTEN_BORN,new SocketCallback(NetConst.RE_PETTEN_BORN,[param1[2],param1[3]]),param1[0],param1[1],10);
      }
      
      private function bornTenPet(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:* = undefined;
         var _loc6_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PETTEN_BORN,this.bornTenPet);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc3_ * 10;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            _loc4_ = [];
            for(_loc5_ in param1.data.pet.va_pet_info)
            {
               if(!MainData.getInstance().petDeputyData.checkHasPet(param1.data.pet.va_pet_info[_loc5_].id))
               {
                  _loc4_.push(param1.data.pet.va_pet_info[_loc5_]);
                  _loc6_ = PetManager.instance.getPetDataByTempID(param1.data.pet.va_pet_info[_loc5_].tid);
                  _loc6_.setData(param1.data.pet.va_pet_info[_loc5_]);
                  MainData.getInstance().petDeputyData.addPet(_loc6_);
                  MainData.getInstance().petDeputyData.cd_status = param1.data.pet.cd_status;
                  MainData.getInstance().petDeputyData.cd_time = param1.data.pet.cd_time;
               }
            }
            sendNotification(NoticeConst.SC_PETTEN_BORN,_loc4_);
         }
      }
      
      public function transferPet(param1:Object) : void
      {
         if(param1[3] != 2000)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRANSFER_COPET,this.transferHandler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRANSFER_COPET,new SocketCallback(NetConst.RE_TRANSFER_COPET,[param1[0],param1[1],param1[3]]),param1[0],param1[1],param1[2]);
         }
         else
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPET_ADVANCETRANSFER,this.transferHighHandler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPET_ADVANCETRANSFER,new SocketCallback(NetConst.RE_COPET_ADVANCETRANSFER,[param1[0],param1[1],param1[3]]),param1[0],param1[1]);
         }
      }
      
      private function transferHighHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPET_ADVANCETRANSFER,this.transferHighHandler);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("deputyPet.59"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            _loc2_ = 0;
            while(_loc2_ < MainData.getInstance().petDeputyData.petList.length)
            {
               MainData.getInstance().petDeputyData.petList.splice(_loc2_);
               _loc2_++;
            }
            for(_loc3_ in param1.data.va_pet_info)
            {
               _loc6_ = PetManager.instance.getPetDataByTempID(param1.data.va_pet_info[_loc3_].tid);
               _loc6_.setData(param1.data.va_pet_info[_loc3_]);
               MainData.getInstance().petDeputyData.addPet(_loc6_);
               MainData.getInstance().petDeputyData.cd_status = param1.data.cd_status;
               MainData.getInstance().petDeputyData.cd_time = param1.data.cd_time;
            }
            _loc4_ = int(param1.callbackParames[0]);
            _loc5_ = int(param1.callbackParames[1]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[2];
            MainData.getInstance().petDeputyData.cur_pet = MainData.getInstance().petDeputyData.cur_co_pet;
            sendNotification(NoticeConst.SC_INTELLIGENCE_DEPUTTRANSFER,{
               "left":_loc4_,
               "right":_loc5_
            });
            sendNotification(NoticeConst.SC_PETQUALITYCHANGE_FRESHHEROINFO);
         }
      }
      
      private function transferHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:PetData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRANSFER_COPET,this.transferHandler);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("deputyPet.59"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            _loc2_ = 0;
            while(_loc2_ < MainData.getInstance().petDeputyData.petList.length)
            {
               MainData.getInstance().petDeputyData.petList.splice(_loc2_);
               _loc2_++;
            }
            for(_loc3_ in param1.data.va_pet_info)
            {
               _loc6_ = PetManager.instance.getPetDataByTempID(param1.data.va_pet_info[_loc3_].tid);
               _loc6_.setData(param1.data.va_pet_info[_loc3_]);
               MainData.getInstance().petDeputyData.addPet(_loc6_);
               MainData.getInstance().petDeputyData.cd_status = param1.data.cd_status;
               MainData.getInstance().petDeputyData.cd_time = param1.data.cd_time;
            }
            _loc4_ = int(param1.callbackParames[0]);
            _loc5_ = int(param1.callbackParames[1]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[2];
            MainData.getInstance().petDeputyData.cur_pet = MainData.getInstance().petDeputyData.cur_co_pet;
            sendNotification(NoticeConst.SC_INTELLIGENCE_DEPUTTRANSFER,{
               "left":_loc4_,
               "right":_loc5_
            });
            sendNotification(NoticeConst.SC_PETQUALITYCHANGE_FRESHHEROINFO);
         }
      }
      
      public function setPetFollow(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_SETFOLLOW,this.petFollowHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_SETFOLLOW,new SocketCallback(NetConst.RE_PET_SETFOLLOW,[param1]),param1);
      }
      
      public function petFollowHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_SETFOLLOW,this.petFollowHandler);
         if(param1.error == "ok")
         {
            if(param1.callbackParames[0])
            {
               MainData.getInstance().petGroupData.is_show_pet = 1;
            }
            else
            {
               MainData.getInstance().petGroupData.is_show_pet = 0;
            }
            sendNotification(NoticeConst.SC_PET_FOLLOW);
         }
      }
      
      public function setCopetFollow(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPET_SETFOLLOW,this.copetFollowHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPET_SETFOLLOW,new SocketCallback(NetConst.RE_COPET_SETFOLLOW,[param1]),param1);
      }
      
      public function copetFollowHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPET_SETFOLLOW,this.copetFollowHandler);
         if(param1.error == "ok")
         {
            if(param1.callbackParames[0])
            {
               MainData.getInstance().petDeputyData.is_show_copet = 1;
            }
            else
            {
               MainData.getInstance().petDeputyData.is_show_copet = 0;
            }
            sendNotification(NoticeConst.SC_COPET_FOLLOW);
         }
      }
      
      public function deputDemutation(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPET_CHANGETOEGG,this.demutationHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPET_CHANGETOEGG,new SocketCallback(NetConst.RE_COPET_CHANGETOEGG,[param1]),param1);
      }
      
      public function demutationHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PetData = null;
         var _loc4_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPET_CHANGETOEGG,this.demutationHandler);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("demutationPet.5"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().petDeputyData.getPetDataByPetID(_loc2_.toString());
            if(_loc2_ == MainData.getInstance().petDeputyData.cur_pet)
            {
               MainData.getInstance().petDeputyData.cur_pet = 0;
               sendNotification(NoticeConst.SC_EQUIPPET_CHANGEFIGHT);
            }
            MainData.getInstance().petDeputyData.removePet(_loc3_);
            for(_loc4_ in param1.data.bagInfo)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc4_),ItemFactory.creatItem(param1.data.bagInfo[_loc4_]));
            }
            MainData.getInstance().userData.gold_num = param1.data.gold;
            sendNotification(NoticeConst.SC_DEMUTATION);
         }
      }
      
      public function skillPoint(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_PET_DANYAO,this.petAddSkillHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_PET_DANYAO,new SocketCallback(NetConst.RE_COPY_PET_DANYAO),param1.petId,param1.itemID,param1.useNum);
      }
      
      private function petAddSkillHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_PET_DANYAO,this.petAddSkillHandler);
         if(param1.data != "err")
         {
            for(_loc2_ in param1.data.baginfo)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(param1.data.baginfo[_loc2_]));
            }
         }
         MainData.getInstance().petDeputyData.getPetDataByPetID(param1.data.petInfo.id).know_points = param1.data.petInfo.know_points;
         sendNotification(NoticeConst.SC_DEPUTPET_SKILL_POINT,param1.data.petInfo.id);
      }
   }
}

