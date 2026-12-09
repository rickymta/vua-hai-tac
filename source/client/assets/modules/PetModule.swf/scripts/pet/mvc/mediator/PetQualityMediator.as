package pet.mvc.mediator
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.pet.PetData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.AssetManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import pet.mvc.command.PetQualityCommand;
   import pet.mvc.proxy.CabinRoomProxy;
   import pet.mvc.proxy.PetDataProxy;
   import pet.mvc.view.PetQualityWin;
   import pet.mvc.view.qualityHeritage.HeritageList;
   import pet.mvc.view.qualityHeritage.QualityHeritagePane;
   import util.Globalization;
   
   public class PetQualityMediator extends PirateMediator
   {
      
      public static const NAME:String = "pet.mvc.mediator.PetQualityMediator";
      
      public static const ITEMID:int = 120038;
      
      public function PetQualityMediator(param1:Object = null)
      {
         super(NAME,param1);
         PetQualityWin(param1).showHander = this.showHandler;
         PetQualityWin(param1).qualityHeritagePane.addEventListener(DataEvent.DATA,this.heritageHandler);
         PetQualityWin(param1).heritageList.addEventListener(HeritageList.SELECTED,this.selectedSrcHandler);
         PetQualityWin(param1).beHeritageList.addEventListener(HeritageList.SELECTED,this.selectedAimHandler);
         PetQualityWin(param1).highHeritageList.addEventListener(HeritageList.SELECTED,this.selectedHighSrcHandler);
         PetQualityWin(param1).highBeHeritageList.addEventListener(HeritageList.SELECTED,this.selectedHighAimHandler);
      }
      
      private function selectedAimHandler(param1:DataEvent) : void
      {
         this.checkSelectPetAndFreshPane(PetQualityWin(viewComponent).beHeritageList,false,param1.data);
      }
      
      private function selectedSrcHandler(param1:DataEvent) : void
      {
         this.checkSelectPetAndFreshPane(PetQualityWin(viewComponent).heritageList,true,param1.data);
      }
      
      private function selectedHighSrcHandler(param1:DataEvent) : void
      {
         this.checkSelPetFreshPane(PetQualityWin(viewComponent).highHeritageList,true,param1.data);
      }
      
      private function selectedHighAimHandler(param1:DataEvent) : void
      {
         this.checkSelPetFreshPane(PetQualityWin(viewComponent).highBeHeritageList,false,param1.data);
      }
      
      private function checkSelPetFreshPane(param1:HeritageList, param2:Boolean, param3:String) : void
      {
         var _loc4_:String = param1.selectedPet;
         var _loc5_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(_loc4_);
         if(_loc5_)
         {
            if(param2)
            {
               PetQualityWin(viewComponent).highQualityHeritagePane.setSrcData(_loc5_);
            }
            else
            {
               PetQualityWin(viewComponent).highQualityHeritagePane.setTarData(_loc5_);
            }
         }
      }
      
      private function checkSelectPetAndFreshPane(param1:HeritageList, param2:Boolean, param3:String) : void
      {
         var _loc4_:String = param1.selectedPet;
         var _loc5_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(_loc4_);
         if(_loc5_)
         {
            if(param2)
            {
               PetQualityWin(viewComponent).qualityHeritagePane.setSrcData(_loc5_);
               this.setHeritagetypeData(_loc5_.transfer_times);
            }
            else
            {
               PetQualityWin(viewComponent).qualityHeritagePane.setTarData(_loc5_);
            }
         }
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc2_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         var _loc3_:Array = _loc2_.getTakePetList();
         PetQualityWin(viewComponent).heritageList.setData(_loc3_,true);
         PetQualityWin(viewComponent).beHeritageList.setData(_loc3_,false);
         PetQualityWin(viewComponent).highHeritageList.setData(_loc3_,true);
         PetQualityWin(viewComponent).highBeHeritageList.setData(_loc3_,false);
         this.setHeritagetypeData();
         this.setHightNum();
      }
      
      private function setHightNum() : void
      {
         var _loc1_:IBasicInterface = ItemManager.getInstance().getItemTemplate(ITEMID.toString());
         var _loc2_:int = int(MainData.getInstance().bagData.userBag.numItems(ITEMID));
         PetQualityWin(viewComponent).highQualityHeritagePane.setRadioData(_loc1_.name,_loc2_);
      }
      
      private function setHeritagetypeData(param1:int = 0) : void
      {
         var _loc2_:CabinRoomProxy = facade.retrieveProxy(CabinRoomProxy.NAME) as CabinRoomProxy;
         var _loc3_:Array = _loc2_.getPetHeritageNeedItem(param1);
         var _loc4_:int = _loc2_.getPetHeritageNeedGold(param1);
         var _loc5_:IBasicInterface = ItemManager.getInstance().getItemTemplate(_loc3_[0]);
         var _loc6_:int = int(MainData.getInstance().bagData.userBag.numItems(_loc3_[0]));
         PetQualityWin(viewComponent).qualityHeritagePane.setRadioData(_loc5_.name,_loc3_[1],_loc6_,_loc4_);
      }
      
      private function heritageHandler(param1:DataEvent) : void
      {
         var _loc2_:CabinRoomProxy = null;
         var _loc5_:PetData = null;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:String = null;
         param1.stopImmediatePropagation();
         _loc2_ = facade.retrieveProxy(CabinRoomProxy.NAME) as CabinRoomProxy;
         var _loc3_:String = PetQualityWin(viewComponent).heritageList.selectedPet;
         var _loc4_:String = PetQualityWin(viewComponent).beHeritageList.selectedPet;
         if(_loc3_ == _loc4_ && _loc3_ != "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.84"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc3_ == "" || _loc4_ == "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.87"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         _loc5_ = MainData.getInstance().petGroupData.getPetDataByPetID(_loc3_);
         switch(param1.data)
         {
            case QualityHeritagePane.HERITAGE_GOLD:
               _loc6_ = _loc2_.getPetHeritageNeedGold(_loc5_.transfer_times);
               if(MainData.getInstance().userData.gold_num < _loc6_)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("petSys.86"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_PET_HERITAGEQUALITY,{
                  "src":_loc3_,
                  "aim":_loc4_,
                  "type":0
               });
               break;
            case QualityHeritagePane.HERITAGE_ITEM:
               _loc7_ = _loc2_.getPetHeritageNeedItem(_loc5_.transfer_times);
               if(MainData.getInstance().bagData.userBag.numItems(_loc7_[0]) < _loc7_[1])
               {
                  _loc8_ = ItemManager.getInstance().getItemTemplate(_loc7_[0]).name;
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("petSys.85"),_loc8_),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_PET_HERITAGEQUALITY,{
                  "src":_loc3_,
                  "aim":_loc4_,
                  "type":1
               });
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_PET_HERITAGEQUALITY,PetQualityCommand);
         facade.registerCommand(NoticeConst.CS_HIGHQUALITYPET,PetQualityCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_PET_HERITAGEQUALITY);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PET_HERITAGEQUALITY,NoticeConst.SC_HIGHQUALITYPET];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var mc:MovieClip = null;
         var aimID:String = null;
         var srcID:String = null;
         var srcPetData:PetData = null;
         var aimPetData:PetData = null;
         var data:Object = null;
         var proxy:PetDataProxy = null;
         var petList:Array = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NoticeConst.SC_PET_HERITAGEQUALITY:
               mc = AssetManager.getMc("PetQualityTransferSuccessMC");
               mc.addFrameScript(mc.totalFrames - 1,function playOverHandler():*
               {
                  mc.stop();
                  mc.parent && mc.parent.removeChild(mc);
                  mc = null;
               });
               mc.x = 304;
               mc.y = 198;
               PetQualityWin(viewComponent).addChild(mc);
               aimID = PetQualityWin(viewComponent).beHeritageList.selectedPet;
               srcID = PetQualityWin(viewComponent).heritageList.selectedPet;
               srcPetData = MainData.getInstance().petGroupData.getPetDataByPetID(srcID);
               aimPetData = MainData.getInstance().petGroupData.getPetDataByPetID(aimID);
               srcPetData && PetQualityWin(viewComponent).qualityHeritagePane.setSrcData(srcPetData);
               aimPetData && PetQualityWin(viewComponent).qualityHeritagePane.setTarData(aimPetData);
               this.setHeritagetypeData(srcPetData ? int(srcPetData.transfer_times) : 0);
               break;
            case NoticeConst.SC_HIGHQUALITYPET:
               mc = AssetManager.getMc("PetQualityTransferSuccessMC");
               mc.addFrameScript(mc.totalFrames - 1,function playOverHandler():*
               {
                  mc.stop();
                  mc.parent && mc.parent.removeChild(mc);
                  mc = null;
               });
               mc.x = 304;
               mc.y = 198;
               PetQualityWin(viewComponent).addChild(mc);
               data = notification.getBody();
               srcPetData = MainData.getInstance().petGroupData.getPetDataByPetID(data[0]);
               aimPetData = MainData.getInstance().petGroupData.getPetDataByPetID(data[1]);
               srcPetData && PetQualityWin(viewComponent).highQualityHeritagePane.setSrcData(srcPetData);
               aimPetData && PetQualityWin(viewComponent).highQualityHeritagePane.setTarData(aimPetData);
               proxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
               petList = proxy.getTakePetList();
               PetQualityWin(viewComponent).highHeritageList.setData(petList,true);
               PetQualityWin(viewComponent).highBeHeritageList.setData(petList,false);
               this.setHightNum();
         }
      }
   }
}

