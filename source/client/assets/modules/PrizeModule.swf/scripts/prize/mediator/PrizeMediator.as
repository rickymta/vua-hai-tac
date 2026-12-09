package prize.mediator
{
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fragment;
   import game.modules.getPrize.GetPrizeUI;
   import game.modules.getPrize.GetPrizeWindow;
   import game.mvc.NoticeConst;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copy.CopyManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import prize.command.PrizeCommand;
   import prize.dataManager.BoxPrizeData;
   import prize.dataManager.PrizeManage;
   import prize.event.PrizeEvent;
   import prize.proxy.PrizeProxy;
   import prize.view.PrizeWindow;
   import util.Globalization;
   
   public class PrizeMediator extends PirateMediator
   {
      
      public static const NAME:String = "PrizeMediator";
      
      private var _prizeWindow:PrizeWindow;
      
      private var _getRewardWindow:GetPrizeWindow;
      
      private var _selCopyId:int = 0;
      
      private var _selBoxId:int = 0;
      
      private var _prizeInfo:Object = {};
      
      public function PrizeMediator(param1:Object = null)
      {
         this._prizeWindow = param1 as PrizeWindow;
         super(NAME,this._prizeWindow);
         this._prizeWindow.showHander = this.showHandler;
         this._prizeWindow.addEventListener(PrizeEvent.SELECT_COPY,this.selectCopyHandler);
         this._prizeWindow.addEventListener(PrizeEvent.SELECT_BOX,this.selectBoxHandler);
         this._getRewardWindow = this._prizeWindow.getRewardWindow;
         this._getRewardWindow.addEventListener(GetPrizeUI.GET_PRIZE,this.getPrizeHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         if(param1)
         {
            this._selCopyId = int(param1.copyId);
         }
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         sendNotification(NoticeConst.CS_ENTER_COPY_PRIZE);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData];
      }
      
      private function setCopyList() : void
      {
         var _loc6_:int = 0;
         var _loc7_:Copy = null;
         var _loc8_:Object = null;
         var _loc1_:PrizeProxy = facade.retrieveProxy(PrizeProxy.NAME) as PrizeProxy;
         var _loc2_:Array = _loc1_.getCanEnterCopyIds();
         var _loc3_:Array = PrizeManage.instance.hasPrizeCopyId();
         var _loc4_:Array = [];
         var _loc5_:Array = [];
         for each(_loc6_ in _loc3_)
         {
            if(_loc2_.indexOf(_loc6_) != -1)
            {
               _loc7_ = CopyManager.getCopy(_loc6_);
               _loc8_ = {
                  "id":_loc7_.id,
                  "level":_loc7_.level,
                  "name":_loc7_.name
               };
               _loc4_.push(_loc8_);
               _loc5_.push(_loc7_.id);
            }
         }
         if(_loc5_.indexOf(this._selCopyId) == -1)
         {
            this._selCopyId = _loc5_[_loc5_.length - 1];
         }
         this._prizeWindow.setCopys(_loc4_,this._selCopyId);
      }
      
      private function setSelCopyPrizeInfo(param1:int) : void
      {
         var _loc2_:PrizeProxy = facade.retrieveProxy(PrizeProxy.NAME) as PrizeProxy;
         var _loc3_:Array = PrizeManage.instance.getBoxScroesById(param1);
         this._prizeInfo.curStar = _loc2_.getCopyStarNum(param1);
         this._prizeInfo.maxStar = PrizeManage.instance.getPrizeMaxScroes(param1);
         this._prizeInfo.boxScore = _loc3_;
         this._prizeInfo.boxInfo = PrizeManage.instance.getTreasureBoxInfo(param1);
         this._prizeInfo.boxItem = PrizeManage.instance.getBoxItem(param1);
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_.push(_loc2_.prizeIsGet(_loc6_,param1));
            _loc6_++;
         }
         this._prizeInfo.boxIsGetPrize = _loc5_;
         this._prizeInfo.rate = _loc2_.getCopyProcess(param1);
         this._prizeInfo.copyCompleteStar = PrizeManage.instance.getCompleteTypeStar(param1);
         PrizeManage.instance.getPrizeTypeInfo(param1);
         var _loc7_:Array = PrizeManage.instance.getEvaluArmysId();
         this._prizeInfo.appraiseInfo = PrizeManage.instance.getEvaluTypeInfo();
         this._prizeInfo.appraiseResult = _loc2_.getAppraisalData(param1,_loc7_);
         var _loc8_:Array = PrizeManage.instance.getChallengeArmysId();
         this._prizeInfo.challengeInfo = PrizeManage.instance.getchallengeTypeInfo();
         this._prizeInfo.chanllengeResult = _loc2_.getArmyDefeatNums(param1,_loc8_);
         this._prizeInfo.specialInfo = PrizeManage.instance.getspecialTypeInfo();
         this._prizeInfo.specialResult = _loc2_.getSpecialPrizeIds(param1);
         this._prizeWindow.setPrizeInfo(this._prizeInfo);
      }
      
      private function selectCopyHandler(param1:PrizeEvent) : void
      {
         var _loc2_:PrizeProxy = facade.retrieveProxy(PrizeProxy.NAME) as PrizeProxy;
         this._selCopyId = param1.selectId;
         if(_loc2_.getCopyInfoMap()[this._selCopyId])
         {
            this.setSelCopyPrizeInfo(this._selCopyId);
         }
         else
         {
            sendNotification(NoticeConst.CS_CURRENT_COPY_PRIZE,{"copyId":this._selCopyId});
         }
      }
      
      private function selectBoxHandler(param1:PrizeEvent) : void
      {
         var _loc2_:PrizeProxy = facade.retrieveProxy(PrizeProxy.NAME) as PrizeProxy;
         this._selBoxId = param1.selectId;
         var _loc3_:int = _loc2_.getCopyStarNum(this._selCopyId);
         var _loc4_:Boolean = _loc2_.prizeIsGet(this._selBoxId,this._selCopyId);
         PopUpCenter.addPopUp(this._getRewardWindow.name,this._getRewardWindow,true,true);
         this._getRewardWindow.setBoxPrizeInfo(PrizeManage.instance.getBoxPrizeInfo(this._selBoxId,this._selCopyId),_loc3_,_loc4_);
      }
      
      private function getPrizeHandler(param1:Event) : void
      {
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc2_:PrizeProxy = facade.retrieveProxy(PrizeProxy.NAME) as PrizeProxy;
         var _loc3_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         var _loc4_:BoxPrizeData = PrizeManage.instance.getBoxPrizeInfo(this._selBoxId,this._selCopyId);
         PopUpCenter.removePopUp(this._getRewardWindow.name);
         var _loc5_:Array = _loc4_.itemId;
         var _loc6_:int = 0;
         if(_loc4_.itemId.length == 0)
         {
            sendNotification(NoticeConst.CS_GET_PRIZE,{
               "copyId":this._selCopyId,
               "boxId":this._selBoxId
            });
            return;
         }
         for each(_loc7_ in _loc5_)
         {
            _loc8_ = _loc7_.split("|")[0];
            _loc9_ = int(_loc7_.split("|")[1]);
            if(ItemManager.getInstance().getItemTemplate(_loc8_) is Template_Equipment)
            {
               _loc6_++;
            }
            else if(ItemManager.getInstance().getItemTemplate(_loc8_) is Template_Fragment)
            {
               if(MainData.getInstance().bagData.userBag.getItemGridByTempID(int(_loc8_)) == -1)
               {
                  _loc6_++;
               }
            }
         }
         if(_loc3_ < _loc6_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyPrize.1"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GET_PRIZE,{
            "copyId":this._selCopyId,
            "boxId":this._selBoxId
         });
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(PrizeProxy.NAME))
         {
            facade.registerProxy(new PrizeProxy());
         }
         facade.registerCommand(NoticeConst.CS_GET_PRIZE,PrizeCommand);
         facade.registerCommand(NoticeConst.CS_ENTER_COPY_PRIZE,PrizeCommand);
         facade.registerCommand(NoticeConst.CS_CURRENT_COPY_PRIZE,PrizeCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GET_PRIZE);
         facade.removeCommand(NoticeConst.CS_ENTER_COPY_PRIZE);
         facade.removeCommand(NoticeConst.CS_CURRENT_COPY_PRIZE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_PRIZE:
               this._prizeWindow.setGetPrizeBox(this._selBoxId);
               break;
            case NoticeConst.SC_ENTER_COPY_PRIZE:
               this.setCopyList();
               sendNotification(NoticeConst.CS_CURRENT_COPY_PRIZE,{"copyId":this._selCopyId});
               break;
            case NoticeConst.SC_CURRENT_COPY_PRIZE:
               this.setSelCopyPrizeInfo(this._selCopyId);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_PRIZE,NoticeConst.SC_ENTER_COPY_PRIZE,NoticeConst.SC_CURRENT_COPY_PRIZE];
      }
   }
}

