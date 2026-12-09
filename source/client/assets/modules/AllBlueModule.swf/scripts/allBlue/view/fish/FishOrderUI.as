package allBlue.view.fish
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.dataVo.OrderData;
   import allBlue.event.FishOrderEvent;
   import allBlue.view.AllblueWindow;
   import allBlue.view.component.BreedOrderItem;
   import allBlue.view.component.FishTips;
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FishOrderUI extends Sprite
   {
      
      public static const ORDER_NUM:int = 3;
      
      public static const ORDER_HEIGHT:int = 36;
      
      public var closeUpBtn:ImgButton;
      
      public var openUpBtn:ImgButton;
      
      public var infoContainer:Sprite;
      
      private var _surBreedLabel:Label;
      
      private var _surStealLabel:Label;
      
      private var _surWillLabel:Label;
      
      private var _surMonsterLabel:Label;
      
      private var _orderItemArr:Array = [];
      
      public function FishOrderUI()
      {
         var _loc3_:BreedOrderItem = null;
         super();
         this.infoContainer = new Sprite();
         this.addChild(this.infoContainer);
         var _loc1_:UISkin = UIManager.getUISkin("black_bg");
         _loc1_.setSize(225,260);
         this.infoContainer.addChild(_loc1_);
         this.closeUpBtn = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         this.addChild(this.closeUpBtn);
         this.closeUpBtn.addEventListener(MouseEvent.CLICK,this.onClickPackBtnHandler);
         this.openUpBtn = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         this.addChild(this.openUpBtn);
         this.openUpBtn.visible = false;
         this.openUpBtn.addEventListener(MouseEvent.CLICK,this.onClickPackBtnHandler);
         var _loc2_:int = 0;
         while(_loc2_ < ORDER_NUM)
         {
            _loc3_ = new BreedOrderItem();
            _loc3_.x = 8;
            _loc3_.y = 21 + _loc2_ * ORDER_HEIGHT;
            _loc3_.orderId = _loc2_;
            this.infoContainer.addChild(_loc3_);
            this._orderItemArr.push(_loc3_);
            _loc3_.addEventListener(BreedOrderItem.BREED_FISH,this.onFishHandler);
            _loc3_.addEventListener(BreedOrderItem.PROTECTED_FISH,this.onFishHandler);
            _loc3_.addEventListener(BreedOrderItem.GET_FISH,this.onFishHandler);
            _loc3_.addEventListener(BreedOrderItem.OPEN_ORDER,this.onFishHandler);
            _loc2_++;
         }
         this._surBreedLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._surBreedLabel.x = 8;
         this._surBreedLabel.y = 21 + ORDER_HEIGHT * 3;
         this.infoContainer.addChild(this._surBreedLabel);
         this._surStealLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._surStealLabel.x = 8;
         this._surStealLabel.y = 21 + ORDER_HEIGHT * 4;
         this.infoContainer.addChild(this._surStealLabel);
         this._surWillLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._surWillLabel.x = 8;
         this._surWillLabel.y = 21 + ORDER_HEIGHT * 5;
         this.infoContainer.addChild(this._surWillLabel);
         this._surMonsterLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._surMonsterLabel.x = 8;
         this._surMonsterLabel.y = 21 + ORDER_HEIGHT * 6;
         this.infoContainer.addChild(this._surMonsterLabel);
      }
      
      private function onClickPackBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         if(_loc2_ == this.closeUpBtn)
         {
            TweenLite.to(this.infoContainer,0.2,{"x":-240});
            this.openUpBtn.visible = true;
            _loc2_.visible = false;
         }
         else
         {
            TweenLite.to(this.infoContainer,0.2,{"x":0});
            this.closeUpBtn.visible = true;
            _loc2_.visible = false;
         }
      }
      
      private function onFishHandler(param1:Event) : void
      {
         var _loc2_:BreedOrderItem = param1.target as BreedOrderItem;
         switch(param1.type)
         {
            case BreedOrderItem.BREED_FISH:
               this.dispatchEvent(new FishOrderEvent(FishOrderEvent.BREED_FISH,_loc2_.orderId));
               break;
            case BreedOrderItem.PROTECTED_FISH:
               this.dispatchEvent(new FishOrderEvent(FishOrderEvent.PROTECTED_FISH,_loc2_.orderId));
               break;
            case BreedOrderItem.GET_FISH:
               this.dispatchEvent(new FishOrderEvent(FishOrderEvent.GET_FISH,_loc2_.orderId,_loc2_.fishId));
               break;
            case BreedOrderItem.OPEN_ORDER:
               this.dispatchEvent(new FishOrderEvent(FishOrderEvent.OPEN_ORDER,_loc2_.orderId));
         }
      }
      
      public function setOrderListData(param1:Array, param2:int, param3:int, param4:int, param5:int, param6:int) : void
      {
         var _loc7_:OrderData = null;
         var _loc8_:BreedOrderItem = null;
         var _loc9_:int = 0;
         if(param1)
         {
            _loc9_ = 0;
            while(_loc9_ < param1.length)
            {
               _loc7_ = param1[_loc9_];
               _loc8_ = this._orderItemArr[_loc9_];
               _loc8_.setData(_loc7_);
               _loc9_++;
            }
         }
         if(param2 > 0)
         {
            this._surBreedLabel.defaultTextFormat = TextFormatLib.format_0x00FF00_12px;
            this._surBreedLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.60"),param2,AllblueWindow.breedTimesMax);
         }
         else
         {
            this._surBreedLabel.defaultTextFormat = TextFormatLib.grey_12px;
            this._surBreedLabel.text = Globalization.getString("allBlueFish.61");
         }
         if(param4 > 0)
         {
            this._surStealLabel.defaultTextFormat = TextFormatLib.format_0x00FF00_12px;
            this._surStealLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.62"),param4);
         }
         else
         {
            this._surStealLabel.defaultTextFormat = TextFormatLib.grey_12px;
            this._surStealLabel.text = Globalization.getString("allBlueFish.63");
         }
         if(param5 > 0)
         {
            this._surWillLabel.defaultTextFormat = TextFormatLib.format_0x00FF00_12px;
            this._surWillLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.64"),param5);
         }
         else
         {
            this._surWillLabel.defaultTextFormat = TextFormatLib.grey_12px;
            this._surWillLabel.text = Globalization.getString("allBlueFish.65");
         }
      }
      
      public function showMonsterNum(param1:Array = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = AllBlueManager.instance.getMonsterMaxNum();
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            if(param1[_loc4_].times > 0)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         var _loc5_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step59));
         if(_loc5_)
         {
            this._surMonsterLabel.visible = true;
            this._surMonsterLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.100"),_loc2_,_loc3_);
         }
         else
         {
            this._surMonsterLabel.visible = false;
         }
      }
      
      public function getFishToBag(param1:int, param2:int, param3:Object) : void
      {
         var orderItem:BreedOrderItem;
         var point:Point;
         var bagPoint:Point;
         var fishTips:FishTips;
         var fishIcon:Icon = null;
         var fishId:int = param1;
         var orderId:int = param2;
         var itemInfo:Object = param3;
         fishIcon = new Icon();
         fishIcon.setData(UrlManager.getAllBlueIMG("fishSmall" + fishId));
         orderItem = this._orderItemArr[orderId];
         point = orderItem.localToGlobal(new Point(150,0));
         fishIcon.x = point.x;
         fishIcon.y = point.y;
         Core.mainView.addChild(fishIcon);
         bagPoint = new Point(Core.stgW - 100,2);
         TweenLite.to(fishIcon,2,{
            "x":bagPoint.x,
            "y":bagPoint.y,
            "scaleX":0.5,
            "scaleY":0.5,
            "visible":false,
            "onComplete":function():void
            {
               fishIcon.parent && fishIcon.parent.removeChild(fishIcon);
               fishIcon.dispose();
               fishIcon = null;
            }
         });
         fishTips = new FishTips();
         fishTips.showTips(itemInfo,point);
      }
      
      public function stopAllTimer() : void
      {
         var _loc2_:BreedOrderItem = null;
         var _loc1_:int = 0;
         while(_loc1_ < ORDER_NUM)
         {
            _loc2_ = this._orderItemArr[_loc1_];
            _loc2_.breedTimer.stop();
            _loc2_.breedTimer = null;
            _loc1_++;
         }
      }
   }
}

