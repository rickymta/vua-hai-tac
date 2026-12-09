package allBlue.view.mainUI
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.dataVo.OrderData;
   import allBlue.event.FishOrderEvent;
   import allBlue.mediator.FriendFishMediator;
   import allBlue.view.component.FishMove;
   import allBlue.view.component.FishTips;
   import allBlue.view.component.FriendOrderItem;
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FriendFishMainUI extends UISprite
   {
      
      private var _topBtnContainer:Sprite;
      
      private var _bagBtn:ImgButton;
      
      public var exitBtn:ImgButton;
      
      private var _infoContainer:Sprite;
      
      private var _surStealLabel:Label;
      
      private var _surWillLabel:Label;
      
      private var _friendOrderContainer:Sprite;
      
      private var _friendOrderListArr:Array = [];
      
      private var _bigFishContainer:Sprite;
      
      private var _friendId:int;
      
      public function FriendFishMainUI()
      {
         var _loc5_:FriendOrderItem = null;
         super();
         var _loc1_:MovieClip = AssetManager.getMc("AllBlueFishBg");
         this.addChildAt(_loc1_,0);
         this._bigFishContainer = new Sprite();
         this._bigFishContainer.y = 100;
         this._topBtnContainer = new Sprite();
         this.addChild(this._topBtnContainer);
         this._bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this._topBtnContainer.addChild(this._bagBtn);
         this._bagBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this.exitBtn = new ImgButton(UIManager.getMultiUISkin("backAllblue"));
         this.exitBtn.x = this._bagBtn.x + this._bagBtn.width + 8;
         this.exitBtn.y = 4;
         this._topBtnContainer.addChild(this.exitBtn);
         this.exitBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._topBtnContainer.x = Core.stgW - this._topBtnContainer.width;
         this._topBtnContainer.y = 2;
         this._infoContainer = new Sprite();
         this._infoContainer.y = 146;
         this.addChild(this._infoContainer);
         var _loc2_:UISkin = UIManager.getUISkin("black_bg");
         _loc2_.setSize(190,95);
         this._infoContainer.addChild(_loc2_);
         this._surStealLabel = new Label("",TextFormatLib.format_0x00ff42_12px);
         this._surStealLabel.x = 5;
         this._surStealLabel.y = 16;
         this._infoContainer.addChild(this._surStealLabel);
         this._surWillLabel = new Label("",TextFormatLib.format_0x00ff42_12px);
         this._surWillLabel.x = 5;
         this._surWillLabel.y = 48;
         this._infoContainer.addChild(this._surWillLabel);
         this._friendOrderContainer = new Sprite();
         this._friendOrderContainer.x = Core.stgW - 620 >> 1;
         this._friendOrderContainer.y = Core.stgH - 85;
         this.addChild(this._friendOrderContainer);
         var _loc3_:UISkin = UIManager.getUISkin("friendFishInfoBg");
         this._friendOrderContainer.addChild(_loc3_);
         var _loc4_:int = 0;
         while(_loc4_ < 3)
         {
            _loc5_ = new FriendOrderItem();
            _loc5_.orderId = _loc4_;
            _loc5_.y = 9;
            this._friendOrderContainer.addChild(_loc5_);
            this._friendOrderListArr.push(_loc5_);
            if(_loc4_ == 0)
            {
               _loc5_.x = 27;
            }
            else if(_loc4_ == 1)
            {
               _loc5_.x = 224;
            }
            else if(_loc4_ == 2)
            {
               _loc5_.x = 415;
            }
            _loc5_.stealBtn.addEventListener(MouseEvent.CLICK,this.onFriendHandler);
            _loc5_.willBtn.addEventListener(MouseEvent.CLICK,this.onFriendHandler);
            _loc4_++;
         }
         AppFacade.instance.registerMediator(new FriendFishMediator(this));
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         switch(param1.target)
         {
            case this._bagBtn:
               _loc2_ = new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open);
               if(_loc2_ == null)
               {
                  return;
               }
               _loc2_.isCenter = true;
               _loc2_.isModel = true;
               if(_loc2_)
               {
                  if(PopUpCenter.containsWin(_loc2_.moduleName))
                  {
                     _loc2_.action = ModuleParams.act_Close;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               }
         }
      }
      
      private function onFriendHandler(param1:MouseEvent) : void
      {
         var _loc2_:FriendOrderItem = param1.target.parent as FriendOrderItem;
         var _loc3_:ImgButton = param1.target as ImgButton;
         var _loc4_:int = _loc2_.orderId;
         switch(_loc3_)
         {
            case _loc2_.stealBtn:
               this.dispatchEvent(new FishOrderEvent(FishOrderEvent.ENTER_FRIEND_STEAL,_loc4_,this._friendId));
               break;
            case _loc2_.willBtn:
               this.dispatchEvent(new FishOrderEvent(FishOrderEvent.ENTER_FRIEND_WILL,_loc4_,this._friendId));
         }
      }
      
      public function setFriendFish(param1:Array) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:MovieClip = null;
         var _loc7_:FishMove = null;
         var _loc8_:int = 0;
         var _loc9_:MovieClip = null;
         var _loc10_:Number = NaN;
         this.removeFriendFish();
         if(param1 == null)
         {
            return;
         }
         this.addChild(this._bigFishContainer);
         for each(_loc2_ in param1)
         {
            _loc3_ = AllBlueManager.instance.getFishNumById(_loc2_.fishId);
            _loc4_ = 0;
            if(_loc3_ >= 5)
            {
               _loc8_ = int(_loc2_.multiple);
               while(_loc4_ < _loc8_)
               {
                  _loc9_ = AssetManager.getMc("GroupFish" + _loc2_.fishId);
                  _loc7_ = new FishMove(_loc9_,300,100,700,300);
                  _loc7_.lastX = 300 + Math.random() * 800;
                  _loc7_.lastY = 100 + Math.random() * 100;
                  _loc7_.add();
                  _loc7_.move();
                  this._bigFishContainer.addChild(_loc7_);
                  _loc4_++;
               }
            }
            else
            {
               _loc8_ = _loc3_ * _loc2_.multiple;
               while(_loc4_ < _loc8_)
               {
                  _loc5_ = AllBlueManager.instance.getFishIconUrl(_loc2_.fishId,3);
                  _loc6_ = AssetManager.getMc(_loc5_);
                  _loc7_ = new FishMove(_loc6_,300,100,700,300);
                  _loc10_ = Math.random();
                  _loc7_.lastX = 300 + Math.random() * 800;
                  _loc7_.lastY = 100 + Math.random() * 200;
                  _loc7_.add();
                  _loc7_.move();
                  this._bigFishContainer.addChild(_loc7_);
                  _loc4_++;
               }
            }
         }
      }
      
      public function removeFriendFish() : void
      {
         var _loc1_:FishMove = null;
         this._bigFishContainer.parent && this._bigFishContainer.parent.removeChild(this._bigFishContainer);
         while(this._bigFishContainer.numChildren)
         {
            _loc1_ = this._bigFishContainer.removeChildAt(0) as FishMove;
            _loc1_.remove();
            _loc1_ = null;
         }
      }
      
      public function setFriendOrderData(param1:int, param2:int, param3:int, param4:int, param5:Array, param6:Boolean) : void
      {
         var _loc7_:FriendOrderItem = null;
         var _loc8_:OrderData = null;
         this._friendId = param1;
         if(param2 > 0)
         {
            this._surStealLabel.defaultTextFormat = TextFormatLib.format_0x00ff42_12px;
            this._surStealLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.62"),param2);
         }
         else
         {
            this._surStealLabel.defaultTextFormat = TextFormatLib.grey_12px;
            this._surStealLabel.text = Globalization.getString("allBlueFish.63");
         }
         if(param3 > 0 || param4 > 0)
         {
            this._surWillLabel.defaultTextFormat = TextFormatLib.format_0x00ff42_12px;
            this._surWillLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.64"),param3,param4);
         }
         else
         {
            this._surWillLabel.defaultTextFormat = TextFormatLib.grey_12px;
            this._surWillLabel.text = Globalization.getString("allBlueFish.65");
         }
         var _loc9_:int = 0;
         while(_loc9_ < param5.length)
         {
            _loc7_ = this._friendOrderListArr[_loc9_];
            _loc7_.friendId = param1;
            _loc8_ = param5[_loc9_];
            _loc7_.setOrderData(_loc8_,param6);
            _loc9_++;
         }
      }
      
      public function stealItemToBag(param1:int, param2:Object) : void
      {
         var fishTips:FishTips;
         var img:Bitmap = null;
         var bagPoint:Point = null;
         var orderId:int = param1;
         var itemInfo:Object = param2;
         var friendOrderItem:FriendOrderItem = this._friendOrderListArr[orderId];
         var itemPoint:Point = friendOrderItem.localToGlobal(new Point(0,-55));
         var point:Point = friendOrderItem.fishIcon.localToGlobal(new Point(0,0));
         img = friendOrderItem.fishIcon.clone();
         if(img)
         {
            img.x = point.x;
            img.y = point.y;
            Core.topView.addChild(img);
            bagPoint = new Point(Core.stgW - 100,2);
            TweenLite.to(img,1,{
               "x":bagPoint.x,
               "y":bagPoint.y,
               "scaleX":0.5,
               "scaleY":0.5,
               "visible":false,
               "onComplete":function():void
               {
                  img.parent && img.parent.removeChild(img);
                  img = null;
               }
            });
         }
         if(itemInfo == null)
         {
            return;
         }
         fishTips = new FishTips();
         fishTips.showTips(itemInfo,itemPoint);
      }
      
      public function willTips(param1:int) : void
      {
         var reduceTime:int;
         var baseBelly:int;
         var getBelly:int;
         var tipsText:String;
         var tipsLabel:Label;
         var tipSp:Sprite = null;
         var timeMc:MovieClip = null;
         var orderId:int = param1;
         var friendOrderItem:FriendOrderItem = this._friendOrderListArr[orderId];
         var point:Point = friendOrderItem.localToGlobal(new Point(0,-55));
         tipSp = new Sprite();
         timeMc = AssetManager.getMc("ReduceTimeFish");
         timeMc.play();
         reduceTime = AllBlueManager.instance.getWillReduceTime();
         baseBelly = AllBlueManager.instance.getWillBaseBelly();
         getBelly = baseBelly * MainData.getInstance().groupData.roleModle.level;
         tipsText = StringUtil.substitute(Globalization.getString("allBlueFish.87"),reduceTime / 60,getBelly);
         tipsLabel = new Label(tipsText,TextFormatLib.format_0xfcff00_18px);
         tipsLabel.x = timeMc.width;
         timeMc.y = 12;
         tipSp.x = point.x + 10;
         tipSp.y = point.y;
         tipSp.addChild(timeMc);
         tipSp.addChild(tipsLabel);
         Core.topView.addChild(tipSp);
         TweenLite.to(tipSp,3.5,{
            "delay":1,
            "alpha":0,
            "onComplete":function():void
            {
               tipSp.parent && tipSp.parent.removeChild(tipSp);
               timeMc.stop();
               timeMc = null;
               tipsLabel = null;
               tipSp = null;
            }
         });
      }
      
      public function resize() : void
      {
         this._topBtnContainer.x = Core.stgW - this._topBtnContainer.width;
         this._infoContainer.y = 146;
         this._friendOrderContainer.x = Core.stgW - 620 >> 1;
         this._friendOrderContainer.y = Core.stgH - 85;
      }
      
      public function stopAllTimer() : void
      {
         var _loc2_:FriendOrderItem = null;
         var _loc1_:int = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = this._friendOrderListArr[_loc1_];
            _loc2_.matureTimer.stop();
            _loc2_.matureTimer = null;
            _loc1_++;
         }
      }
   }
}

