package ordeal.mvc.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.PertnerInfo;
   import ordeal.mvc.data.RewardData;
   import ordeal.mvc.view.ui.StarGiftItem;
   import util.Globalization;
   
   public class PertnerOrdealStarGiftView extends PopUpWindow
   {
      
      public static const NAME:String = "ordeal.mvc.view.PartnerOrdealGiftView";
      
      private var _pItemList:Array;
      
      private var _scrollPane:ScrollPane;
      
      private var _button:ImgButton;
      
      private var _currList:StarGiftItem;
      
      public function PertnerOrdealStarGiftView()
      {
         super(430,395,UIManager.getUISkin("expeditionWin"));
         setTitleImageData(UIManager.getUISkin("title_starAward").bitmapData);
         this.closeBtn.alpha = 0;
         this.showHander = this.showFunction;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(415,300);
         this.addChild(_loc1_);
         _loc1_.x = 8;
         _loc1_.y = 28;
         this._pItemList = [];
         this._scrollPane = new ScrollPane(410,280);
         this._scrollPane.x = 8;
         this._scrollPane.y = 36;
         this.addChild(this._scrollPane);
         this._button = new ImgButton(UIManager.getMultiUISkin("btn_get"));
         this._button.addEventListener(MouseEvent.CLICK,this.onButtonHandler);
         this.addChild(this._button);
         this._button.x = 180;
         this._button.y = 335;
         var _loc2_:Label = new Label(Globalization.getString("pertnerOrdeal.35"),TextFormatLib.gold_12px);
         this.addChild(_loc2_);
         _loc2_.x = (this.width - _loc2_.textWidth) / 2;
         _loc2_.y = this._button.y + this._button.height + 2;
      }
      
      protected function onButtonHandler(param1:MouseEvent) : void
      {
         this.checkBag();
      }
      
      private function showFunction(param1:Object) : void
      {
         this.setData(param1);
      }
      
      private function initEvent() : void
      {
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:RewardData = null;
         var _loc5_:int = 0;
         var _loc6_:StarGiftItem = null;
         var _loc7_:StarGiftItem = null;
         var _loc2_:int = 0;
         var _loc3_:int = LevelInfo.getInstance().pertnerData.star;
         for each(_loc4_ in param1)
         {
            _loc6_ = new StarGiftItem(_loc4_.index);
            _loc6_.setData(_loc4_);
            this._scrollPane.addToPane(_loc6_);
            this._pItemList.push(_loc6_);
            _loc6_.x = 21 - 8;
            _loc6_.y = 70 * _loc2_ + 10;
            _loc2_++;
         }
         _loc5_ = 0;
         while(_loc5_ < this._pItemList.length)
         {
            _loc7_ = this._pItemList[_loc5_];
            if(_loc3_ <= _loc7_.index && _loc3_ >= 1)
            {
               _loc7_.setState(true);
               this._currList = _loc7_;
               return;
            }
            _loc5_++;
         }
         this._button.enabled = _loc3_ > 0;
      }
      
      private function checkBag() : void
      {
         var idStr:String;
         var xml:XML;
         var curChearr:Array = null;
         var pertnerData:PertnerInfo = null;
         var goldArr:Array = null;
         var challenge_num_bought:int = 0;
         var gold:int = 0;
         var list:Array = null;
         var obj:Object = null;
         var ob:Object = null;
         curChearr = [];
         if(this._currList)
         {
            list = this._currList.list;
            for each(obj in list)
            {
               ob = new Object();
               ob.itemTempId = obj.itemId;
               ob.num = int(obj.num);
               if(obj.itemId != LevelInfo.BELLYFLAG && obj.itemId != LevelInfo.TRIALFLAG)
               {
                  curChearr.push(ob);
               }
            }
         }
         pertnerData = LevelInfo.getInstance().pertnerData;
         idStr = this._currList.id;
         xml = XmlManager.pertner_reward.mountain_second_reward.(@id == idStr)[0];
         goldArr = String(xml.@goldCost).split("|");
         challenge_num_bought = pertnerData.dailyGoldReset;
         challenge_num_bought = Math.min(goldArr.length - 1,challenge_num_bought);
         gold = int(goldArr[challenge_num_bought]);
         if(pertnerData.dailyFetch <= 0)
         {
            if(MainData.getInstance().userData.gold_num >= gold)
            {
               PopUpCenter.confirmWin2(StringUtil.substitute(Globalization.getString("pertnerOrdeal.30"),gold),function():void
               {
                  if(MainData.getInstance().bagData.userBag.checkBagIsFull(curChearr))
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("peakedness.54"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.CS_PERTNERORDEAL_GETDAILYGIFT);
               },null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
            }
            else
            {
               PopUpCenter.confirmWin2(Globalization.getString("pertnerOrdeal.36"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
            }
         }
         else
         {
            if(MainData.getInstance().bagData.userBag.checkBagIsFull(curChearr))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("peakedness.54"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_PERTNERORDEAL_GETDAILYGIFT);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override public function get width() : Number
      {
         return 430;
      }
      
      override public function get height() : Number
      {
         return 395;
      }
   }
}

