package pet.mvc.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.pet.PetData;
   import game.events.BaseEvent;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.manager.XmlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.event.TabEvent;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import pet.mvc.command.PetBornCommand;
   import pet.mvc.proxy.CabinRoomProxy;
   import pet.mvc.proxy.PetDataProxy;
   import pet.mvc.view.DeputyPetWindow;
   import pet.mvc.view.ResetDeputPetWin;
   import pet.mvc.view.deputyCompound.PetCompoundInfoPane;
   import pet.mvc.view.deputyCompound.PetGroupPane;
   import pet.mvc.view.deputyCompound.PetList;
   import pet.mvc.view.deputyCompound.PetListWin;
   import pet.mvc.view.deputyCompound.PetSwallowPane;
   import pet.mvc.view.petInfo.PetInfoImgPane;
   import pet.mvc.view.petInfo.PetQualityReiforceWin;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class DeputyPetMediator extends PirateMediator
   {
      
      public static const NAME:String = "DeputyPetMediator";
      
      public var leftPetData:PetData;
      
      public var rightPetData:PetData;
      
      private var selectedPet:PetData;
      
      private var selectedPetId:int = 1;
      
      private var resetWin:ResetDeputPetWin;
      
      private var costBelly:int;
      
      private var sun:int;
      
      private var flag:Boolean = false;
      
      private var percent:int = 100;
      
      private var leftDeputData:PetData;
      
      private var rightDeputData:PetData;
      
      private var cloneData:PetData;
      
      private var costGold:int = 2000;
      
      public function DeputyPetMediator(param1:Object = null)
      {
         super(NAME,param1);
         DeputyPetWindow(param1).showHander = this.showHandler;
         DeputyPetWindow(param1).petList.addEventListener(PetList.SELECTED,this.selectedSrcHandler);
         DeputyPetWindow(param1).bePetList.addEventListener(PetList.SELECTED,this.selectedAimHandler);
         DeputyPetWindow(param1).compoundPetPane.compoundBtn.addEventListener(MouseEvent.CLICK,this.compoundClickHandler);
         DeputyPetWindow(param1).compoundPetPane.compoundTenBtn.addEventListener(MouseEvent.CLICK,this.compoundTenClickHandler);
         DeputyPetWindow(param1).compoundPetPane.btn_cd.addEventListener(MouseEvent.CLICK,this.clearCDHandler);
         DeputyPetWindow(param1).petListWin.addEventListener("petInfo_detail",this.showPetInfo);
         DeputyPetWindow(param1).leftPetList.addEventListener("petDeputInfo_detail",this.showLeftDeputPetInfo);
         DeputyPetWindow(param1).rightPetList.addEventListener("petDeputInfo_detail",this.showRightDeputPetInfo);
         DeputyPetWindow(param1).petShowInfo.addEventListener(PetInfoImgPane.LOCK_SKILL,this.lockSkill_Handler);
         DeputyPetWindow(param1).petShowInfo.addEventListener(PetInfoImgPane.UNLOCK_SKILL,this.unlockSkill_Handler);
         DeputyPetWindow(param1).petShowInfo.addEventListener(PetInfoImgPane.KNOW_SKILL,this.knowSkill_Handler);
         DeputyPetWindow(param1).petShowInfo.addEventListener(PetInfoImgPane.RESET_PET,this.resetPet_Handler);
         DeputyPetWindow(param1).petShowInfo.addEventListener(PetInfoImgPane.RELIFE_PET,this.relifePet_Handler);
         DeputyPetWindow(param1).petShowFishInfo.addEventListener(PetQualityReiforceWin.FRESH_QUALITY,this.freshQualityHandler);
         DeputyPetWindow(param1).petShowFishInfo.addEventListener(PetQualityReiforceWin.ROLLBACK_FRESH,this.rollBackFreshHandler);
         DeputyPetWindow(param1).petShowFishInfo.addEventListener(PetQualityReiforceWin.COMMIT_FRESH,this.commitFreshHandler);
         DeputyPetWindow(param1).petDescWin.equip_btn.addEventListener(MouseEvent.CLICK,this.equipPetHandler);
         DeputyPetWindow(param1).petDescWin.unequip_btn.addEventListener(MouseEvent.CLICK,this.unequipHander);
         DeputyPetWindow(param1).petDescWin.protect_btn.addEventListener(MouseEvent.CLICK,this.protect_btnHandler);
         DeputyPetWindow(param1).petDescWin.unprotect_btn.addEventListener(MouseEvent.CLICK,this.unprotect_btnHandler);
         DeputyPetWindow(param1).petDescWin.grade_btn.addEventListener(MouseEvent.CLICK,this.gradeHandler);
         DeputyPetWindow(param1).petDescWin.demutation.addEventListener(MouseEvent.CLICK,this.demutationHandler);
         DeputyPetWindow(param1).petListWin.addEventListener(PetListWin.SELL_PET,this.setPet_Handler);
         DeputyPetWindow(param1).petListWin.addEventListener(PetListWin.OPEN_DEPOT_SLOT,this.openPetDepotSlot_Handler);
         DeputyPetWindow(param1).middlePetDeput.goldminBtn.addEventListener(MouseEvent.CLICK,this.goldHandler);
         DeputyPetWindow(param1).middlePetDeput.goldmodBtn.addEventListener(MouseEvent.CLICK,this.goldHandler);
         DeputyPetWindow(param1).middlePetDeput.goldmaxBtn.addEventListener(MouseEvent.CLICK,this.goldHandler);
         DeputyPetWindow(param1).middlePetDeput.deputTransfer.addEventListener(MouseEvent.CLICK,this.deputTransHandler);
         DeputyPetWindow(param1).tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
      }
      
      private function demutationHandler(param1:MouseEvent) : void
      {
         var petData:PetData = null;
         var event:MouseEvent = param1;
         if(this.selectedPetId)
         {
            petData = MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString());
            if(petData.lv >= 10)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("demutationPet.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("demutationPet.1"),petData.costGold,petData.name),function():void
            {
               if(petData.costGold > MainData.getInstance().userData.gold_num)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("demutationPet.2"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
               {
                  if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
                  {
                     sendNotification(NoticeConst.CS_DEMUTATION,selectedPetId);
                  }
                  return;
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("demutationPet.3"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            },null,0,true);
         }
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(DeputyPetWindow(viewComponent).tab.selectedIndex == 1 || DeputyPetWindow(viewComponent).tab.selectedIndex == 2)
         {
            DeputyPetWindow(viewComponent).setSize(717,476);
         }
         else
         {
            DeputyPetWindow(viewComponent).setSize(717,437);
         }
         if(DeputyPetWindow(viewComponent).tab.selectedIndex != 2)
         {
            this.leftDeputData = null;
            DeputyPetWindow(viewComponent).middlePetDeput.leftInfo.setData(null);
            this.rightDeputData = null;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.setData(null);
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp.visible = false;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp1.visible = false;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow.visible = false;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow1.visible = false;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen.visible = false;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen1.visible = false;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt.visible = false;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt1.visible = false;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy.visible = false;
            DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy1.visible = false;
         }
         else
         {
            DeputyPetWindow(viewComponent).leftPetList.selectedPet = "";
            DeputyPetWindow(viewComponent).rightPetList.selectedPet = "";
         }
      }
      
      private function deputTransHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         if(Boolean(this.leftDeputData) && Boolean(this.rightDeputData))
         {
            if(this.leftDeputData.id == this.rightDeputData.id)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.55"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(this.leftDeputData.quality > this.rightDeputData.quality)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.69"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(!(this.cloneData.pow_cur != this.rightDeputData.pow_cur || this.cloneData.sen_cur != this.rightDeputData.sen_cur || this.cloneData.int_cur != this.rightDeputData.int_cur || this.cloneData.phy_cur != this.rightDeputData.phy_cur || this.cloneData.getNatural_skill().lv > this.rightDeputData.getNatural_skill().lv && this.costGold == 2000))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.58"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(MainData.getInstance().userData.gold_num < this.costGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.56"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(PackPassWordLockDataManager.getInstance().popUpLockWindow())
            {
               return;
            }
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("deputyPet.57"),this.costGold),function():void
            {
               sendNotification(NoticeConst.CS_INTELLIGENCE_DEPUTTRANSFER,[leftDeputData.id,rightDeputData.id,percent,costGold]);
            },null,0,true);
         }
         else
         {
            if(!this.leftDeputData)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.70"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(!this.rightDeputData)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.71"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
      }
      
      private function goldHandler(param1:MouseEvent) : void
      {
         switch(param1.currentTarget.name)
         {
            case "10":
               this.percent = 60;
               break;
            case "1000":
               this.percent = 100;
               break;
            case "2000":
               this.percent = 100;
         }
         this.costGold = int(param1.currentTarget.name);
         this.setDeputData(this.percent);
      }
      
      private function clearCDHandler(param1:MouseEvent) : void
      {
         var costGold:int = 0;
         var event:MouseEvent = param1;
         var xml:XML = XmlManager.getXml("pet_room").children()[0];
         var time:Number = TimeManager.getInstance().getTime() / 1000;
         var send:Number = MainData.getInstance().petDeputyData.cd_time - time;
         costGold = Math.ceil(send / xml.@Cdclear);
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("deputyPet.2"),costGold),function():void
         {
            if(MainData.getInstance().userData.gold_num < costGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.3"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else
            {
               sendNotification(NoticeConst.CS_CLEARCDTIME,[costGold,costBelly,1]);
            }
         },null,0,true);
      }
      
      private function gradeHandler(param1:MouseEvent) : void
      {
         var _loc2_:PetSwallowPane = null;
         param1.stopImmediatePropagation();
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            _loc2_ = new PetSwallowPane();
            if(this.selectedPet)
            {
               PopUpCenter.addPopUp(PetSwallowPane.NAME,_loc2_,true,true,{
                  "petData":this.selectedPet,
                  "petList":MainData.getInstance().petDeputyData.petList
               });
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
         }
      }
      
      private function unprotect_btnHandler(param1:MouseEvent) : void
      {
         if(this.selectedPetId)
         {
            sendNotification(NoticeConst.CS_UNPROTECT_FUPET,this.selectedPetId);
         }
      }
      
      private function protect_btnHandler(param1:MouseEvent) : void
      {
         if(this.selectedPetId)
         {
            sendNotification(NoticeConst.CS_PROTECT_FUPET,this.selectedPetId);
         }
      }
      
      public function setPet_Handler(param1:Event) : void
      {
         var petData:PetData = null;
         var e:Event = param1;
         if(this.selectedPetId)
         {
            if(this.selectedPetId == MainData.getInstance().petDeputyData.cur_pet)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.31"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else
            {
               petData = MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString());
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("deputyPet.5"),petData.name,petData.base_sellValue),function():void
               {
                  sendNotification(NoticeConst.CS_SELL_FUPET,[selectedPetId,petData.base_sellValue]);
               },null,0,true);
            }
         }
      }
      
      private function openPetDepotSlot_Handler(param1:Event) : void
      {
         var needGold:int = 0;
         var okHandler:Function = null;
         var event:Event = param1;
         okHandler = function():void
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("petSys.64"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_OPENWAREHOUSESLOT,needGold);
         };
         var proxy:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         var openNum:int = int(MainData.getInstance().petDeputyData.pet_slots);
         var xml:XML = XmlManager.getXml("pet_room").children()[0];
         needGold = int(xml.@expansiongold) + (openNum - int(xml.@knapsack)) * int(xml.@goldup);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_OPENDEPOTSLOT_PET))
         {
            okHandler();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("deputyPet.47"),openNum + 1,needGold),okHandler,null,0,true);
      }
      
      private function unequipHander(param1:MouseEvent) : void
      {
         if(this.selectedPetId)
         {
            sendNotification(NoticeConst.CS_UNEQUIPPET,this.selectedPetId);
         }
      }
      
      private function equipPetHandler(param1:MouseEvent) : void
      {
         if(this.selectedPetId)
         {
            sendNotification(NoticeConst.CS_EQUIP_FUPET,this.selectedPetId);
         }
      }
      
      private function commitFreshHandler(param1:Event) : void
      {
         if(this.selectedPetId)
         {
            sendNotification(NoticeConst.CS_COMMITREFRESH,this.selectedPetId);
         }
      }
      
      private function rollBackFreshHandler(param1:Event) : void
      {
         if(this.selectedPetId)
         {
            sendNotification(NoticeConst.CS_ROLLBACKREFRESH,this.selectedPetId);
         }
      }
      
      private function freshQualityHandler(param1:DataEvent) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         var _loc3_:PetData = MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString());
         if(_loc3_)
         {
            _loc4_ = Number(_loc3_.getPetMaxQualityInfo());
            _loc5_ = Number(_loc3_.getPetMaxQualityInfo());
            _loc6_ = Number(_loc3_.getPetMaxQualityInfo());
            _loc7_ = Number(_loc3_.getPetMaxQualityInfo());
            if(_loc7_ == 0 || _loc6_ == 0 || _loc4_ == 0 || _loc5_ == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.40"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(_loc7_ == _loc3_.int_cur && _loc6_ == _loc3_.phy_cur && _loc4_ == _loc3_.pow_cur && _loc5_ == _loc3_.sen_cur)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.38"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(_loc2_.getItemNumByTempID(int(param1.data)) < _loc3_.getCostFoodNum())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("petSys.53"),MessageReceive.getItemColorName(int(param1.data))),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_REFRESHQUALIFICATIONS,{
               "petID":this.selectedPetId,
               "tempID":param1.data
            });
         }
      }
      
      private function lockSkill_Handler(param1:DataEvent) : void
      {
         var lockedNum:int = 0;
         var vip:int = 0;
         var canLockSkillNum:int = 0;
         var lockNeedGold:int = 0;
         var event:DataEvent = param1;
         var selectPet:PetData = MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString());
         if(selectPet.getLockSkillNum() < CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getMaxLockSkillLen())
         {
            lockedNum = int(selectPet.getLockSkillNum());
            vip = int(MainData.getInstance().userData.vip);
            canLockSkillNum = int(VIPManager.instance.getVIPDataByVIP(vip).getLockNum());
            if(canLockSkillNum <= lockedNum)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("pet.48"),lockedNum),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            else
            {
               lockNeedGold = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getLockNeedGoldByLockNum(lockedNum + 1);
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("pet.49"),lockNeedGold),function():void
               {
                  if(lockNeedGold > MainData.getInstance().userData.gold_num)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("pet.50"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                  }
                  else
                  {
                     sendNotification(NoticeConst.CS_FUPET_LOCKSKILL,{
                        "petID":selectedPetId,
                        "skillID":event.data
                     });
                  }
               },null,0,true);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.51"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function knowSkill_Handler(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_FUPET_UNDERSTAND,this.selectedPetId);
         GuideManager.getInstance().nextStep(Step.PETINFO);
         GuideManager.getInstance().nextStep(Step.PETTRAIN);
      }
      
      private function unlockSkill_Handler(param1:DataEvent) : void
      {
         var event:DataEvent = param1;
         var selectPet:PetData = MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString());
         var skillname:String = selectPet.getSkillDataBySKillID(int(event.data)).name;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("pet.47"),skillname),function():void
         {
            sendNotification(NoticeConst.CS_FUPET_UNLOCKSKILL,{
               "petID":selectedPetId,
               "skillID":event.data
            });
         },null,0,true);
      }
      
      private function compoundTenClickHandler(param1:MouseEvent) : void
      {
         var xml:XML = null;
         var xmlPet:XML = null;
         var xmlLeft:XML = null;
         var time:Number = NaN;
         var send:Number = NaN;
         var CDtime:Number = NaN;
         var costGold:int = 0;
         var allCD:int = 0;
         var num:int = 0;
         var gold:int = 0;
         var bornNum:int = 0;
         var nextTime:int = 0;
         var num1:int = 0;
         var event:MouseEvent = param1;
         if(Boolean(this.rightPetData) && Boolean(this.leftPetData))
         {
            if(this.sun < 6)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.35"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(MainData.getInstance().userData.belly_num < this.costBelly * 10)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.6"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else
            {
               if(MainData.getInstance().petDeputyData.pet_slots - MainData.getInstance().petDeputyData.petList.length <= 9)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("deputyPet.8"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               xml = XmlManager.getXml("pet_room").children()[0];
               xmlPet = XmlManager.getXml("pet").elements().(@id == rightPetData.tid)[0];
               xmlLeft = XmlManager.getXml("pet").elements().(@id == leftPetData.tid)[0];
               time = TimeManager.getInstance().getTime() / 1000;
               send = int(MainData.getInstance().petDeputyData.cd_time - time);
               if(send < 0)
               {
                  send = 0;
               }
               CDtime = 0;
               costGold = 0;
               allCD = int(xmlLeft.@CD) + int(xmlPet.@CD);
               if(MainData.getInstance().petDeputyData.cd_status == "B")
               {
                  costGold += Math.ceil(send / int(xml.@Cdclear));
                  num = Math.ceil(xml.@CD / allCD);
                  gold = Math.ceil(allCD * num / int(xml.@Cdclear));
                  bornNum = Math.floor(9 / num);
                  costGold += bornNum * gold;
               }
               else
               {
                  nextTime = int(xml.@CD - send);
                  num = Math.ceil(nextTime / allCD);
                  costGold = Math.ceil((num * allCD + send) / int(xml.@Cdclear));
                  num1 = Math.ceil(xml.@CD / allCD);
                  gold = Math.ceil(allCD * num1 / int(xml.@Cdclear));
                  bornNum = Math.floor((9 - num) / num1);
                  costGold += bornNum * gold;
               }
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("deputyPet.7"),costGold),function():void
               {
                  if(MainData.getInstance().userData.gold_num < costGold)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("deputyPet.3"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                  }
                  else
                  {
                     sendNotification(NoticeConst.CS_PETTEN_BORN,[rightPetData.id,leftPetData.id,costGold,costBelly]);
                  }
               },null,0,true);
            }
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("deputyPet.9"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      private function resetPet_Handler(param1:Event) : void
      {
         var selectPet:PetData;
         var eggName:String;
         var knowPointsGap:int;
         var needGold:int;
         var eggs:Array;
         var needEggID:int = 0;
         var event:Event = param1;
         if(this.selectedPetId == 0)
         {
            return;
         }
         selectPet = MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString());
         needEggID = int(selectPet.reset_needID);
         eggName = ItemManager.getInstance().getItemTemplate(needEggID.toString()).name;
         knowPointsGap = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getLvperKnowPoints();
         needGold = Math.floor(selectPet.lv / knowPointsGap) * selectPet.grow_comprehend + 1;
         eggs = MainData.getInstance().bagData.userBag.getItemsByCondition(function(param1:Item):Boolean
         {
            return param1.itemTemplateID == needEggID;
         });
         ItemManager.getInstance().getItemTemplate(needEggID.toString());
         this.resetWin = new ResetDeputPetWin();
         if(!this.resetWin.hasEventListener(ResetDeputPetWin.RESETPET_TYPE))
         {
            this.resetWin.addEventListener(ResetDeputPetWin.RESETPET_TYPE,function(param1:DataEvent):void
            {
               resetWin.removeEventListener(ResetDeputPetWin.RESETPET_TYPE,arguments.callee);
               if(int(param1.data) == ResetDeputPetWin.TYPE_GOLD)
               {
                  sendNotification(NoticeConst.CS_FUPET_RESET,selectedPetId);
               }
            });
         }
         this.resetWin.setData(eggName,eggs.length,needGold,MainData.getInstance().userData.gold_num);
         PopUpCenter.addPopUp(Guid.getUID(),this.resetWin,true);
      }
      
      private function relifePet_Handler(param1:Event) : void
      {
         var _loc2_:int = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getPetRebornLv();
         var _loc3_:String = StringUtil.substitute(Globalization.getString("pet.54"),_loc2_);
         PopUpCenter.confirmWin(_loc3_,this.confirmRebornPet_Handler,null,0,true);
      }
      
      private function confirmRebornPet_Handler() : void
      {
         var _loc1_:PetData = MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString());
         var _loc2_:int = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getPetRebornLv();
         if(_loc1_.lv >= _loc2_)
         {
            sendNotification(NoticeConst.CS_FUPET_PETREBORN,this.selectedPetId);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("pet.55"),_loc2_),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function showLeftDeputPetInfo(param1:BaseEvent) : void
      {
         this.leftDeputData = param1.data as PetData;
         if(this.rightDeputData)
         {
            this.setDeputData(this.percent);
         }
         DeputyPetWindow(viewComponent).middlePetDeput.leftInfo.setData(param1.data as PetData);
      }
      
      private function showRightDeputPetInfo(param1:BaseEvent) : void
      {
         this.rightDeputData = param1.data as PetData;
         DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.setData(param1.data as PetData);
         if(this.leftDeputData)
         {
            this.setDeputData(this.percent);
         }
      }
      
      public function setDeputData(param1:int) : void
      {
         if(Boolean(this.rightDeputData) && Boolean(this.leftDeputData))
         {
            this.cloneData = this.rightDeputData.clone();
            this.cloneData.id = this.rightDeputData.id;
            if(this.rightDeputData.id == this.leftDeputData.id)
            {
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp1.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow1.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen1.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt1.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy1.visible = false;
            }
            else
            {
               this.cloneData.exp += int(this.leftDeputData.getAllPetExp());
               this.cloneData.pow_cur = Math.min(Math.max(this.leftDeputData.pow_cur * (param1 / 100),this.rightDeputData.pow_cur),this.cloneData.getPetMaxQualityInfo());
               this.cloneData.sen_cur = Math.min(Math.max(this.leftDeputData.sen_cur * (param1 / 100),this.rightDeputData.sen_cur),this.cloneData.getPetMaxQualityInfo());
               this.cloneData.int_cur = Math.min(Math.max(this.leftDeputData.int_cur * (param1 / 100),this.rightDeputData.int_cur),this.cloneData.getPetMaxQualityInfo());
               this.cloneData.phy_cur = Math.min(Math.max(this.leftDeputData.phy_cur * (param1 / 100),this.rightDeputData.phy_cur),this.cloneData.getPetMaxQualityInfo());
               this.cloneData.getNatural_skill().lv = Math.max(this.leftDeputData.getNatural_skill().lv,this.rightDeputData.getNatural_skill().lv);
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.setData(this.cloneData);
               if(this.cloneData.lv == this.rightDeputData.lv)
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp1.visible = true;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp.visible = false;
               }
               else
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp1.visible = false;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp.visible = true;
               }
               if(this.cloneData.pow_cur == this.rightDeputData.pow_cur)
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow1.visible = true;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow.visible = false;
               }
               else
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow.visible = true;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow1.visible = false;
               }
               if(this.cloneData.sen_cur == this.rightDeputData.sen_cur)
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen1.visible = true;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen.visible = false;
               }
               else
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen.visible = true;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen1.visible = false;
               }
               if(this.cloneData.int_cur == this.rightDeputData.int_cur)
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt1.visible = true;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt.visible = false;
               }
               else
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt.visible = true;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt1.visible = false;
               }
               if(this.cloneData.phy_cur == this.rightDeputData.phy_cur)
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy1.visible = true;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy.visible = false;
               }
               else
               {
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy.visible = true;
                  DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy1.visible = false;
               }
            }
         }
      }
      
      private function showPetInfo(param1:BaseEvent) : void
      {
         if(param1.data)
         {
            this.selectedPet = PetData(param1.data);
            this.selectedPetId = int(PetData(param1.data).id);
            DeputyPetWindow(viewComponent).petDescWin.descTxt.text = this.selectedPet.description;
         }
         else
         {
            this.selectedPet = null;
            this.selectedPetId = 0;
         }
         var _loc2_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         DeputyPetWindow(viewComponent).petShowInfo.setData(this.selectedPet);
         DeputyPetWindow(viewComponent).petShowFishInfo.setData(this.selectedPet);
         DeputyPetWindow(viewComponent).petShowFishInfo.createRadioGroups(_loc2_.getReinforceFishes());
         if(MainData.getInstance().petDeputyData.curPet)
         {
            if(int(MainData.getInstance().petDeputyData.curPet.id) == this.selectedPetId)
            {
               DeputyPetWindow(viewComponent).petDescWin.equip_btn.visible = false;
               DeputyPetWindow(viewComponent).petDescWin.unequip_btn.visible = true;
            }
            else
            {
               DeputyPetWindow(viewComponent).petDescWin.equip_btn.visible = true;
               DeputyPetWindow(viewComponent).petDescWin.unequip_btn.visible = false;
            }
         }
         if(this.selectedPetId)
         {
            if(MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString()).lock)
            {
               DeputyPetWindow(viewComponent).petDescWin.protect_btn.visible = false;
               DeputyPetWindow(viewComponent).petDescWin.unprotect_btn.visible = true;
            }
            else
            {
               DeputyPetWindow(viewComponent).petDescWin.protect_btn.visible = true;
               DeputyPetWindow(viewComponent).petDescWin.unprotect_btn.visible = false;
            }
         }
      }
      
      private function compoundClickHandler(param1:MouseEvent) : void
      {
         var xml:XML = null;
         var time:Number = NaN;
         var send:Number = NaN;
         var costGold:int = 0;
         var event:MouseEvent = param1;
         if(Boolean(this.rightPetData) && Boolean(this.leftPetData))
         {
            if(this.sun < 6)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.35"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(MainData.getInstance().userData.belly_num < this.costBelly)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.6"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else
            {
               if(MainData.getInstance().petDeputyData.petList.length >= MainData.getInstance().petDeputyData.pet_slots)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("deputyPet.8"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(MainData.getInstance().petDeputyData.cd_status != "B")
               {
                  sendNotification(NoticeConst.CS_PET_BORN,[this.leftPetData.id,this.rightPetData.id,this.costBelly]);
                  return;
               }
               xml = XmlManager.getXml("pet_room").children()[0];
               time = TimeManager.getInstance().getTime() / 1000;
               send = MainData.getInstance().petDeputyData.cd_time - time;
               costGold = Math.ceil(send / xml.@Cdclear);
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("deputyPet.34"),costGold),function():void
               {
                  if(MainData.getInstance().userData.gold_num < costGold)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("deputyPet.3"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                  }
                  else
                  {
                     sendNotification(NoticeConst.CS_CLEARCDTIME,[costGold,costBelly,2]);
                     flag = true;
                  }
               },null,0,true);
            }
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("deputyPet.9"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      private function selectedAimHandler(param1:DataEvent) : void
      {
         this.checkSelectPetAndFreshPane(DeputyPetWindow(viewComponent).bePetList,false,param1.data);
      }
      
      private function selectedSrcHandler(param1:DataEvent) : void
      {
         this.checkSelectPetAndFreshPane(DeputyPetWindow(viewComponent).petList,true,param1.data);
      }
      
      private function checkSelectPetAndFreshPane(param1:PetList, param2:Boolean, param3:String) : void
      {
         var _loc4_:String = param1.selectedPet;
         var _loc5_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(_loc4_);
         if(_loc5_)
         {
            if(param2)
            {
               this.leftPetData = _loc5_;
               DeputyPetWindow(viewComponent).compoundPetPane.setPetData(_loc5_,param2);
               DeputyPetWindow(viewComponent).bePetList.updatePet(_loc5_);
               DeputyPetWindow(viewComponent).petList.selectPet(_loc5_);
               this.setPetTime();
            }
            else
            {
               this.rightPetData = _loc5_;
               DeputyPetWindow(viewComponent).compoundPetPane.setPetData(_loc5_,param2);
               DeputyPetWindow(viewComponent).petList.updatePet(_loc5_);
               DeputyPetWindow(viewComponent).bePetList.selectPet(_loc5_);
               this.setPetTime();
            }
         }
      }
      
      public function setPetTime() : void
      {
         var _loc1_:XMLList = null;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.costBelly = 0;
         if(Boolean(this.leftPetData) && Boolean(this.rightPetData))
         {
            _loc1_ = XmlManager.pet_reproduce.children();
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length())
            {
               _loc3_ = String(_loc1_[_loc2_].@Pet).split(",");
               _loc4_ = _loc3_.indexOf(this.leftPetData.petModel);
               _loc5_ = _loc3_.indexOf(this.rightPetData.petModel);
               if(!(_loc4_ == -1 || _loc4_ == -1))
               {
                  this.costBelly = int(_loc1_[_loc2_].@belly);
                  break;
               }
               this.sun = this.leftPetData.quality + this.rightPetData.quality;
               if(this.sun == int(_loc1_[_loc2_].@Quality))
               {
                  this.costBelly = int(_loc1_[_loc2_].@belly);
                  break;
               }
               _loc2_++;
            }
            if(this.costBelly)
            {
               DeputyPetWindow(viewComponent).compoundPetPane.costBelly.text = String(this.costBelly);
            }
         }
      }
      
      public function showHandler(param1:Object) : void
      {
         var _loc5_:Array = null;
         var _loc2_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         var _loc3_:Array = _loc2_.getTakePetList();
         DeputyPetWindow(viewComponent).petList.setData(_loc3_,true);
         DeputyPetWindow(viewComponent).bePetList.setData(_loc3_,false);
         if(_loc3_[0])
         {
            this.leftPetData = _loc3_[0];
            DeputyPetWindow(viewComponent).compoundPetPane.setPetData(_loc3_[0],true);
            DeputyPetWindow(viewComponent).bePetList.updatePet(_loc3_[0]);
            DeputyPetWindow(viewComponent).petList.selectPet(_loc3_[0]);
         }
         if(_loc3_[1])
         {
            this.rightPetData = _loc3_[1];
            DeputyPetWindow(viewComponent).compoundPetPane.setPetData(_loc3_[1],false);
            DeputyPetWindow(viewComponent).petList.updatePet(_loc3_[1]);
            DeputyPetWindow(viewComponent).bePetList.selectPet(_loc3_[1]);
         }
         this.setPetTime();
         DeputyPetWindow(viewComponent).compoundPetPane.setTime();
         var _loc4_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         if(MainData.getInstance().petDeputyData.petList.length != 0)
         {
            _loc5_ = [];
            _loc5_ = DeputyPetWindow(viewComponent).petListWin.getInvitePetsData(MainData.getInstance().petDeputyData.petList);
            DeputyPetWindow(viewComponent).petListWin.selectedPet = PetData(_loc5_[0]).id;
         }
         DeputyPetWindow(viewComponent).petListWin.setData(MainData.getInstance().petDeputyData.petList,MainData.getInstance().petDeputyData.pet_slots);
         DeputyPetWindow(viewComponent).leftPetList.setData(MainData.getInstance().petDeputyData.petList,1);
         DeputyPetWindow(viewComponent).rightPetList.setData(MainData.getInstance().petDeputyData.petList,1);
         DeputyPetWindow(viewComponent).petShowFishInfo.setData(this.selectedPet);
         DeputyPetWindow(viewComponent).petShowFishInfo.createRadioGroups(_loc4_.getReinforceFishes());
         if(MainData.getInstance().petDeputyData.curPet)
         {
            DeputyPetWindow(viewComponent).petListWin.setEquip(int(MainData.getInstance().petDeputyData.curPet.id));
            if(int(MainData.getInstance().petDeputyData.curPet.id) == this.selectedPetId)
            {
               DeputyPetWindow(viewComponent).petDescWin.equip_btn.visible = false;
               DeputyPetWindow(viewComponent).petDescWin.unequip_btn.visible = true;
            }
            else
            {
               DeputyPetWindow(viewComponent).petDescWin.equip_btn.visible = true;
               DeputyPetWindow(viewComponent).petDescWin.unequip_btn.visible = false;
            }
         }
         if(this.selectedPetId)
         {
            if(MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString()).lock)
            {
               DeputyPetWindow(viewComponent).petDescWin.protect_btn.visible = false;
               DeputyPetWindow(viewComponent).petDescWin.unprotect_btn.visible = true;
            }
            else
            {
               DeputyPetWindow(viewComponent).petDescWin.protect_btn.visible = true;
               DeputyPetWindow(viewComponent).petDescWin.unprotect_btn.visible = false;
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PET_BORN,NoticeConst.SC_UPDATE_PETINFO,NoticeConst.SC_UPDATE_PETINFOSKILL,NoticeConst.SC_REFRESHQUALIFICATIONS,NoticeConst.SC_ROLLBACKREFRESH,NoticeConst.SC_PETTEN_BORN,NoticeConst.SC_EQUIP_FUPET,NoticeConst.SC_UNEQUIPPET,NoticeConst.SC_OPENWAREHOUSESLOT,NoticeConst.SC_PROTECT_FUPET,NoticeConst.SC_SELL_FUPET,NoticeConst.SC_UNPROTECT_FUPET,NoticeConst.SC_SWALLOWALLINFO,NoticeConst.SC_CLEARCDTIME,NoticeConst.SC_COMMITREFRESHDUPET,NoticeConst.SC_INTELLIGENCE_DEPUTTRANSFER,NoticeConst.SC_DEMUTATION,NoticeConst.SC_DEPUTPET_SKILL_POINT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var proxyData:PetDataProxy = null;
         var selectPet:PetData = null;
         var proxy1:PetDataProxy = null;
         var petDt:PetData = null;
         var id:int = 0;
         var petData:PetData = null;
         var obj:Object = null;
         var arr:Array = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NoticeConst.SC_PET_BORN:
               DeputyPetWindow(viewComponent).compoundPetPane.effect.visible = true;
               DeputyPetWindow(viewComponent).compoundPetPane.effect.play();
               DeputyPetWindow(viewComponent).compoundPetPane.effect.addFrameScript(DeputyPetWindow(viewComponent).compoundPetPane.effect.totalFrames - 1,function():void
               {
                  DeputyPetWindow(viewComponent).compoundPetPane.effect.visible = false;
                  DeputyPetWindow(viewComponent).compoundPetPane.effect.stop();
                  var _loc1_:Array = notification.getBody() as Array;
                  DeputyPetWindow(viewComponent).petListWin.setData(MainData.getInstance().petDeputyData.petList,MainData.getInstance().petDeputyData.pet_slots);
                  var _loc2_:PetData = MainData.getInstance().petDeputyData.getPetDataByPetID(_loc1_[0].id);
                  var _loc3_:PetCompoundInfoPane = new PetCompoundInfoPane();
                  PopUpCenter.addPopUp(PetCompoundInfoPane.NAME,_loc3_,true,true,_loc2_);
                  DeputyPetWindow(viewComponent).compoundPetPane.setTime();
                  DeputyPetWindow(viewComponent).leftPetList.setData(MainData.getInstance().petDeputyData.petList,1);
                  DeputyPetWindow(viewComponent).rightPetList.setData(MainData.getInstance().petDeputyData.petList,1);
                  var _loc4_:Array = MainData.getInstance().copetRoomData.copetIds.slice();
                  var _loc5_:Array = MainData.getInstance().copetRoomData.needAddPetIdStr.split("|");
                  var _loc6_:int = _loc4_.indexOf(_loc1_[0].tid);
                  var _loc7_:int = _loc5_.indexOf(_loc1_[0].tid.toString());
                  if(_loc6_ == -1 && _loc7_ == -1)
                  {
                     _loc4_.push(_loc1_[0].tid);
                     sendNotification(NoticeConst.CS_COPETCHANGEFIGHT);
                  }
                  MainData.getInstance().copetRoomData.copetIds = _loc4_;
               });
               break;
            case NoticeConst.SC_OPENWAREHOUSESLOT:
            case NoticeConst.SC_SELL_FUPET:
            case NoticeConst.SC_DEMUTATION:
               DeputyPetWindow(viewComponent).compoundPetPane.setTime();
               proxyData = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
               if(MainData.getInstance().petDeputyData.petList.length != 0)
               {
                  arr = [];
                  arr = DeputyPetWindow(viewComponent).petListWin.getInvitePetsData(MainData.getInstance().petDeputyData.petList);
                  DeputyPetWindow(viewComponent).petListWin.selectedPet = PetData(arr[0]).id;
               }
               else
               {
                  DeputyPetWindow(viewComponent).petShowInfo.setData(null);
                  DeputyPetWindow(viewComponent).petDescWin.descTxt.text = "";
               }
               DeputyPetWindow(viewComponent).petListWin.setData(MainData.getInstance().petDeputyData.petList,MainData.getInstance().petDeputyData.pet_slots);
               DeputyPetWindow(viewComponent).petShowFishInfo.setData(this.selectedPet);
               DeputyPetWindow(viewComponent).petShowFishInfo.createRadioGroups(proxyData.getReinforceFishes());
               DeputyPetWindow(viewComponent).leftPetList.setData(MainData.getInstance().petDeputyData.petList,1);
               DeputyPetWindow(viewComponent).rightPetList.setData(MainData.getInstance().petDeputyData.petList,1);
               if(MainData.getInstance().petDeputyData.curPet)
               {
                  DeputyPetWindow(viewComponent).petListWin.setEquip(int(MainData.getInstance().petDeputyData.curPet.id));
                  if(int(MainData.getInstance().petDeputyData.curPet.id) == this.selectedPetId)
                  {
                     DeputyPetWindow(viewComponent).petDescWin.equip_btn.visible = false;
                     DeputyPetWindow(viewComponent).petDescWin.unequip_btn.visible = true;
                  }
                  else
                  {
                     DeputyPetWindow(viewComponent).petDescWin.equip_btn.visible = true;
                     DeputyPetWindow(viewComponent).petDescWin.unequip_btn.visible = false;
                  }
               }
               break;
            case NoticeConst.SC_UPDATE_PETINFOSKILL:
               DeputyPetWindow(viewComponent).petListWin.setData(MainData.getInstance().petDeputyData.petList,MainData.getInstance().petDeputyData.pet_slots);
            case NoticeConst.SC_UPDATE_PETINFO:
               selectPet = MainData.getInstance().petDeputyData.getPetDataByPetID(String(notification.getBody()));
               DeputyPetWindow(viewComponent).petShowFishInfo.setData(this.selectedPet);
               DeputyPetWindow(viewComponent).petShowInfo.setData(this.selectedPet);
               DeputyPetWindow(viewComponent).leftPetList.setData(MainData.getInstance().petDeputyData.petList,1);
               DeputyPetWindow(viewComponent).rightPetList.setData(MainData.getInstance().petDeputyData.petList,1);
               break;
            case NoticeConst.SC_REFRESHQUALIFICATIONS:
               proxy1 = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
               DeputyPetWindow(viewComponent).petShowFishInfo.updateRadioInfoByTempID(int(notification.getBody()),proxy1.getItemNumByTempID(int(notification.getBody())));
               petDt = MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString());
               DeputyPetWindow(viewComponent).petShowFishInfo.setData(petDt);
               break;
            case NoticeConst.SC_ROLLBACKREFRESH:
            case NoticeConst.SC_COMMITREFRESHDUPET:
               petDt = MainData.getInstance().petDeputyData.getPetDataByPetID(this.selectedPetId.toString());
               DeputyPetWindow(viewComponent).petShowFishInfo.setData(petDt);
               break;
            case NoticeConst.SC_PETTEN_BORN:
               DeputyPetWindow(viewComponent).compoundPetPane.effect.visible = true;
               DeputyPetWindow(viewComponent).compoundPetPane.effect.play();
               DeputyPetWindow(viewComponent).compoundPetPane.effect.addFrameScript(DeputyPetWindow(viewComponent).compoundPetPane.effect.totalFrames - 1,function():void
               {
                  var _loc8_:PetData = null;
                  var _loc9_:int = 0;
                  var _loc10_:int = 0;
                  DeputyPetWindow(viewComponent).compoundPetPane.effect.visible = false;
                  DeputyPetWindow(viewComponent).compoundPetPane.effect.stop();
                  var _loc1_:Array = [];
                  var _loc2_:Array = MainData.getInstance().copetRoomData.copetIds.slice();
                  MainData.getInstance().copetRoomData.copetIds = _loc2_;
                  var _loc3_:Array = MainData.getInstance().copetRoomData.needAddPetIdStr.split("|");
                  var _loc4_:Array = notification.getBody() as Array;
                  var _loc5_:int = 0;
                  var _loc6_:int = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     _loc8_ = MainData.getInstance().petDeputyData.getPetDataByPetID(_loc4_[_loc6_].id);
                     _loc1_.push(_loc8_);
                     _loc9_ = _loc2_.indexOf(_loc4_[_loc6_].tid);
                     _loc10_ = _loc3_.indexOf(_loc4_[_loc6_].tid.toString());
                     if(_loc9_ == -1 && _loc10_ == -1)
                     {
                        _loc5_++;
                        _loc2_.push(_loc4_[_loc6_].tid);
                     }
                     _loc6_++;
                  }
                  if(_loc5_ > 0)
                  {
                     sendNotification(NoticeConst.CS_COPETCHANGEFIGHT);
                  }
                  DeputyPetWindow(viewComponent).petListWin.setData(MainData.getInstance().petDeputyData.petList,MainData.getInstance().petDeputyData.pet_slots);
                  var _loc7_:PetGroupPane = new PetGroupPane();
                  PopUpCenter.addPopUp(PetGroupPane.NAME,_loc7_,true,true,_loc1_);
                  DeputyPetWindow(viewComponent).compoundPetPane.setTime();
                  DeputyPetWindow(viewComponent).leftPetList.setData(MainData.getInstance().petDeputyData.petList,1);
                  DeputyPetWindow(viewComponent).rightPetList.setData(MainData.getInstance().petDeputyData.petList,1);
                  MainData.getInstance().copetRoomData.copetIds = _loc2_;
               });
               break;
            case NoticeConst.SC_EQUIP_FUPET:
               id = int(notification.getBody());
               DeputyPetWindow(viewComponent).petListWin.setEquip(id);
               MainData.getInstance().petDeputyData.cur_pet = id;
               petData = MainData.getInstance().petDeputyData.getPetDataByPetID(id.toString());
               DeputyPetWindow(viewComponent).petDescWin.equip_btn.visible = false;
               DeputyPetWindow(viewComponent).petDescWin.unequip_btn.visible = true;
               break;
            case NoticeConst.SC_UNEQUIPPET:
               DeputyPetWindow(viewComponent).petListWin.setEquip(0);
               MainData.getInstance().petDeputyData.cur_pet = 0;
               DeputyPetWindow(viewComponent).petDescWin.equip_btn.visible = true;
               DeputyPetWindow(viewComponent).petDescWin.unequip_btn.visible = false;
               break;
            case NoticeConst.SC_PROTECT_FUPET:
               id = int(notification.getBody());
               MainData.getInstance().petDeputyData.getPetDataByPetID(id.toString()).lock = 1;
               DeputyPetWindow(viewComponent).petDescWin.protect_btn.visible = false;
               DeputyPetWindow(viewComponent).petDescWin.unprotect_btn.visible = true;
               DeputyPetWindow(viewComponent).petListWin.refreshData();
               break;
            case NoticeConst.SC_UNPROTECT_FUPET:
               id = int(notification.getBody());
               MainData.getInstance().petDeputyData.getPetDataByPetID(id.toString()).lock = 0;
               DeputyPetWindow(viewComponent).petDescWin.protect_btn.visible = true;
               DeputyPetWindow(viewComponent).petDescWin.unprotect_btn.visible = false;
               DeputyPetWindow(viewComponent).petListWin.refreshData();
               break;
            case NoticeConst.SC_SWALLOWALLINFO:
               DeputyPetWindow(viewComponent).petListWin.setData(MainData.getInstance().petDeputyData.petList,MainData.getInstance().petDeputyData.pet_slots);
               DeputyPetWindow(viewComponent).leftPetList.setData(MainData.getInstance().petDeputyData.petList,1);
               DeputyPetWindow(viewComponent).rightPetList.setData(MainData.getInstance().petDeputyData.petList,1);
               break;
            case NoticeConst.SC_CLEARCDTIME:
               DeputyPetWindow(viewComponent).compoundPetPane.setTime();
               if(this.flag)
               {
                  sendNotification(NoticeConst.CS_PET_BORN,[this.leftPetData.id,this.rightPetData.id,this.costBelly]);
                  this.flag = false;
               }
               break;
            case NoticeConst.SC_INTELLIGENCE_DEPUTTRANSFER:
               obj = notification.getBody();
               DeputyPetWindow(viewComponent).leftPetList.setData(MainData.getInstance().petDeputyData.petList,1);
               DeputyPetWindow(viewComponent).rightPetList.setData(MainData.getInstance().petDeputyData.petList,1);
               DeputyPetWindow(viewComponent).petListWin.setData(MainData.getInstance().petDeputyData.petList,MainData.getInstance().petDeputyData.pet_slots);
               DeputyPetWindow(viewComponent).leftPetList.selectedPet = "";
               DeputyPetWindow(viewComponent).rightPetList.selectedPet = "";
               this.leftDeputData = null;
               DeputyPetWindow(viewComponent).middlePetDeput.leftInfo.setData(null);
               this.rightDeputData = null;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.setData(null);
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowExp1.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPow1.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowSen1.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowInt1.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy.visible = false;
               DeputyPetWindow(viewComponent).middlePetDeput.rightInfo.arrowPhy1.visible = false;
               break;
            case NoticeConst.SC_DEPUTPET_SKILL_POINT:
               selectPet = MainData.getInstance().petDeputyData.getPetDataByPetID(String(notification.getBody()));
               DeputyPetWindow(viewComponent).petShowInfo.setData(selectPet);
               DeputyPetWindow(viewComponent).petShowInfo.playSkill();
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_PET_BORN,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_PETTEN_BORN,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_COPET_GETUSERPETINFO,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_FUPET_LOCKSKILL,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_FUPET_UNLOCKSKILL,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_FUPET_UNDERSTAND,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_FUPET_RESET,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_FUPET_PETREBORN,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_REFRESHQUALIFICATIONS,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_ROLLBACKREFRESH,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_COMMITREFRESH,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_EQUIP_FUPET,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_UNEQUIPPET,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_OPENWAREHOUSESLOT,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_PROTECT_FUPET,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_SELL_FUPET,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_UNPROTECT_FUPET,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_CLEARCDTIME,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_SELFSWALLOWALL,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_INTELLIGENCE_DEPUTTRANSFER,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_DEMUTATION,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_DEPUTPET_SKILL_POINT,PetBornCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_PET_BORN);
         facade.removeCommand(NoticeConst.CS_PETTEN_BORN);
         facade.removeCommand(NoticeConst.CS_COPET_GETUSERPETINFO);
         facade.removeCommand(NoticeConst.CS_FUPET_LOCKSKILL);
         facade.removeCommand(NoticeConst.CS_FUPET_UNLOCKSKILL);
         facade.removeCommand(NoticeConst.CS_FUPET_UNDERSTAND);
         facade.removeCommand(NoticeConst.CS_FUPET_RESET);
         facade.removeCommand(NoticeConst.CS_FUPET_PETREBORN);
         facade.removeCommand(NoticeConst.CS_REFRESHQUALIFICATIONS);
         facade.removeCommand(NoticeConst.CS_ROLLBACKREFRESH);
         facade.removeCommand(NoticeConst.CS_COMMITREFRESH);
         facade.removeCommand(NoticeConst.CS_EQUIP_FUPET);
         facade.removeCommand(NoticeConst.CS_UNEQUIPPET);
         facade.removeCommand(NoticeConst.CS_OPENWAREHOUSESLOT);
         facade.removeCommand(NoticeConst.CS_PROTECT_FUPET);
         facade.removeCommand(NoticeConst.CS_SELL_FUPET);
         facade.removeCommand(NoticeConst.CS_UNPROTECT_FUPET);
         facade.removeCommand(NoticeConst.CS_CLEARCDTIME);
         facade.removeCommand(NoticeConst.CS_DEMUTATION);
         facade.removeCommand(NoticeConst.CS_DEPUTPET_SKILL_POINT);
      }
      
      public function getView() : DeputyPetWindow
      {
         return this.viewComponent as DeputyPetWindow;
      }
   }
}

