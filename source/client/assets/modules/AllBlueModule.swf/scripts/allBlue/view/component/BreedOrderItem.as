package allBlue.view.component
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.dataVo.OrderData;
   import allBlue.proxy.MyFishProxy;
   import flash.display.InteractiveObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import flash.ui.Mouse;
   import flash.ui.MouseCursor;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.items.ItemManager;
   import game.items.framework.templates.Template_Fish;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.toolTip.ToolTip;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class BreedOrderItem extends Sprite
   {
      
      public static const LEFT_SPACE:int = 60;
      
      public static const BREED_FISH:String = "BreedFish";
      
      public static const PROTECTED_FISH:String = "ProtectedFish";
      
      public static const GET_FISH:String = "GetFish";
      
      public static const OPEN_ORDER:String = "OpenOrder";
      
      private var _orderId:int;
      
      private var _fishId:int;
      
      private var _statusLabel:Label;
      
      private var _outputLable:Label;
      
      private var _willedBtn:ImgButton;
      
      private var _breedBtn:ImgButton;
      
      private var _fishIconSp:Sprite;
      
      private var _fishIcon:UISkin;
      
      private var _getFishBtn:ImgButton;
      
      private var _protectedBtn:ImgButton;
      
      private var _protectedMc:MovieClip;
      
      public var breedTimer:CountTimer;
      
      private var _isFishMove:Boolean;
      
      private var _toolTip:ToolTip;
      
      public function BreedOrderItem()
      {
         super();
         var _loc1_:Label = new Label(Globalization.getString("allBlueFish.32"),TextFormatLib.format_0x00ff42_12px);
         this.addChild(_loc1_);
         this._statusLabel = new Label("",TextFormatLib.format_0x00ff42_12px);
         this.addChild(this._statusLabel);
         this._outputLable = new Label("",TextFormatLib.format_0x00ff42_12px);
         this.addChild(this._outputLable);
         this._outputLable.visible = false;
         this._willedBtn = new ImgButton(UIManager.getMultiUISkin("willFishBtn"));
         this._willedBtn.y = -2;
         BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._willedBtn,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
         this._breedBtn = new ImgButton(UIManager.getMultiUISkin("openBreedOrder"));
         this._breedBtn.setToolTip(Globalization.getString("allBlueFish.58"),UISprite.RIGHT_BOTTOM);
         this._fishIconSp = new Sprite();
         this._fishIconSp.buttonMode = true;
         this._fishIcon = UIManager.getUISkin("fishSmall");
         this._fishIconSp.addChild(this._fishIcon);
         this._getFishBtn = new ImgButton(UIManager.getMultiUISkin("getFishBtn"));
         this._getFishBtn.setToolTip(Globalization.getString("allBlueFish.33"),UISprite.RIGHT_BOTTOM);
         this._protectedBtn = new ImgButton(UIManager.getMultiUISkin("fishProtectedBtn"));
         this._protectedBtn.setToolTip(Globalization.getString("allBlueFish.34"),UISprite.RIGHT_BOTTOM);
         this._protectedMc = AssetManager.getMc("ProtectedFish");
         this._protectedMc.stop();
         this._protectedMc.buttonMode = true;
         this._protectedMc.addEventListener(MouseEvent.ROLL_OVER,this.rollOver);
         this._protectedMc.addEventListener(MouseEvent.ROLL_OUT,this.rollOut);
         this.breedTimer = new CountTimer();
         this.breedTimer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimerHandler);
         this.breedTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onTimerCompleteHandler);
         this._toolTip = new ToolTip(Globalization.getString("allBlueFish.35"));
      }
      
      private function rollOver(param1:MouseEvent) : void
      {
         this._toolTip.x = this._protectedMc.x + this._protectedMc.width;
         this._toolTip.y = this._protectedMc.y + this._protectedMc.height;
         this.addChild(this._toolTip);
      }
      
      private function rollOut(param1:MouseEvent) : void
      {
         this._toolTip.parent && this._toolTip.parent.removeChild(this._toolTip);
      }
      
      private function setBtn(param1:Boolean, param2:InteractiveObject) : void
      {
         if(param1)
         {
            this.addChild(param2);
            param2.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         }
         else
         {
            param2.parent && param2.parent.removeChild(param2);
            param2.removeEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         }
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         switch(_loc2_)
         {
            case this._breedBtn:
               this.dispatchEvent(new Event(BreedOrderItem.BREED_FISH));
               break;
            case this._protectedBtn:
               this.dispatchEvent(new Event(BreedOrderItem.PROTECTED_FISH));
               break;
            case this._getFishBtn:
               this.dispatchEvent(new Event(BreedOrderItem.GET_FISH));
         }
      }
      
      private function onClickText(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event(BreedOrderItem.OPEN_ORDER));
      }
      
      private function onCountTimerHandler(param1:Event) : void
      {
         this._statusLabel.text = this.breedTimer.nextTimeFormat;
      }
      
      private function onTimerCompleteHandler(param1:Event) : void
      {
         this.updateMatureStatus();
      }
      
      private function updateMatureStatus() : void
      {
         this._fishIconSp.x = LEFT_SPACE;
         this.addChild(this._fishIconSp);
         this._outputLable.visible = true;
         this._willedBtn.unSetToolTip();
         this._willedBtn.parent && this._willedBtn.parent.removeChild(this._willedBtn);
         var _loc1_:Template_Fish = ItemManager.getInstance().getItemTemplate(String(this._fishId)) as Template_Fish;
         var _loc2_:int = int(_loc1_.getNum);
         this._outputLable.text = StringUtil.substitute("{0}/{1}",_loc2_,_loc2_);
         this._outputLable.x = LEFT_SPACE + this._fishIcon.width;
         var _loc3_:MyFishProxy = AppFacade.instance.retrieveProxy(MyFishProxy.NAME) as MyFishProxy;
         if(_loc3_)
         {
            _loc3_.updateOrderGetnum(this._orderId);
         }
         this._statusLabel.defaultTextFormat = TextFormatLib.format_0x00ff42_12px;
         this._statusLabel.text = Globalization.getString("allBlueFish.36");
         this._statusLabel.x = this._outputLable.x + this._outputLable.width;
         this.setBtn(false,this._breedBtn);
         this.setBtn(false,this._protectedBtn);
         this.setBtn(true,this._getFishBtn);
         this._getFishBtn.x = this._statusLabel.x + this._statusLabel.width;
         this._getFishBtn.y = -4;
         this._protectedMc.stop();
         this._protectedMc.parent && this._protectedMc.parent.removeChild(this._protectedMc);
      }
      
      public function setData(param1:OrderData) : void
      {
         var tf2:TextFormat;
         var fishTemp:Template_Fish = null;
         var onRollHandler:Function = null;
         var tf:TextFormat = null;
         var fishTemp2:Template_Fish = null;
         var getNum:int = 0;
         var now:int = 0;
         var orderData:OrderData = param1;
         onRollHandler = function(param1:MouseEvent):void
         {
            var _loc2_:Point = null;
            switch(param1.type)
            {
               case MouseEvent.ROLL_OVER:
                  IconInfoMC.setContent(fishTemp);
                  _loc2_ = _fishIcon.localToGlobal(new Point(48,0));
                  IconInfoMC.show(_loc2_,180);
                  break;
               case MouseEvent.ROLL_OUT:
                  IconInfoMC.hide();
            }
         };
         if(orderData == null)
         {
            return;
         }
         this.breedTimer.stop();
         this._willedBtn.unSetToolTip();
         this._willedBtn.parent && this._willedBtn.parent.removeChild(this._willedBtn);
         if(!orderData.isOpen)
         {
            tf = new TextFormat("",12,16711680,null,null,true);
            this._statusLabel.defaultTextFormat = tf;
            this._statusLabel.text = Globalization.getString("allBlueFish.37");
            this._statusLabel.buttonMode = true;
            this._statusLabel.addEventListener(MouseEvent.CLICK,this.onClickText);
            this._statusLabel.x = LEFT_SPACE;
            this.setBtn(false,this._breedBtn);
            this.setBtn(false,this._getFishBtn);
            this.setBtn(false,this._protectedBtn);
            this._fishIconSp.parent && this._fishIconSp.parent.removeChild(this._fishIconSp);
            this._protectedMc.stop();
            this._protectedMc.parent && this._protectedMc.parent.removeChild(this._protectedMc);
            this._outputLable.visible = false;
            return;
         }
         this._statusLabel.buttonMode = false;
         Mouse.cursor = MouseCursor.AUTO;
         tf2 = new TextFormat("",12,65346,null,null,false);
         this._statusLabel.defaultTextFormat = tf2;
         this._statusLabel.removeEventListener(MouseEvent.CLICK,this.onClickText);
         this._fishId = orderData.fishId;
         if(orderData.status == 0)
         {
            this._statusLabel.text = Globalization.getString("allBlueFish.38");
            this._statusLabel.x = LEFT_SPACE;
            this._breedBtn.x = 106;
            this._breedBtn.y = -2;
            this.setBtn(true,this._breedBtn);
            this._fishIconSp.parent && this._fishIconSp.parent.removeChild(this._fishIconSp);
            this.setBtn(false,this._getFishBtn);
            this.setBtn(false,this._protectedBtn);
            this._protectedMc.stop();
            this._protectedMc.parent && this._protectedMc.parent.removeChild(this._protectedMc);
            this._outputLable.visible = false;
            return;
         }
         if(orderData.status == 2)
         {
            this.addChild(this._fishIconSp);
            this._fishIconSp.x = LEFT_SPACE;
            this._outputLable.visible = true;
            fishTemp2 = ItemManager.getInstance().getItemTemplate(String(this._fishId)) as Template_Fish;
            getNum = fishTemp2.getNum * orderData.multiple;
            this._outputLable.text = StringUtil.substitute("{0}/{1}",orderData.surGetNum,getNum);
            this._outputLable.x = LEFT_SPACE + this._fishIcon.width;
            this._statusLabel.text = Globalization.getString("allBlueFish.36");
            this._statusLabel.x = this._outputLable.x + this._outputLable.width;
            this.setBtn(false,this._breedBtn);
            this.setBtn(false,this._protectedBtn);
            this.setBtn(true,this._getFishBtn);
            this._getFishBtn.x = 162;
            this._getFishBtn.y = -4;
            this._protectedMc.stop();
            this._protectedMc.parent && this._protectedMc.parent.removeChild(this._protectedMc);
            if(this._isFishMove)
            {
               return;
            }
         }
         else
         {
            this._statusLabel.defaultTextFormat = TextFormatLib.format_verdana_0x00a8ff_12px;
            now = TimeManager.getInstance().getTime() / 1000;
            orderData.cdTime = orderData.endTime - now;
            if(orderData.cdTime <= 0)
            {
               this.dispatchEvent(new Event(CountTimer.EVENT_TIMERCOMPLETE));
               return;
            }
            this.breedTimer.start(orderData.cdTime);
            this._statusLabel.x = LEFT_SPACE;
            if(orderData.isProtected)
            {
               this.setBtn(false,this._protectedBtn);
               this._protectedMc.x = 180;
               this._protectedMc.y = -6;
               this._protectedMc.play();
               this.addChild(this._protectedMc);
            }
            else
            {
               this.setBtn(true,this._protectedBtn);
               this._protectedBtn.x = 180;
               this._protectedBtn.y = -6;
               this._protectedMc.stop();
               this._protectedMc.parent && this._protectedMc.parent.removeChild(this._protectedMc);
            }
            this._willedBtn.x = LEFT_SPACE + this._statusLabel.width;
            this._willedBtn.setToolTip(StringUtil.substitute(Globalization.getString("allBlueFish.84"),orderData.surWishedTimes,AllBlueManager.instance.getWillTimesOrder()));
            this.addChild(this._willedBtn);
            this._fishIconSp.x = this._willedBtn.x + this._willedBtn.width;
            this.addChild(this._fishIconSp);
            this._outputLable.visible = false;
            this.setBtn(false,this._breedBtn);
            this.setBtn(false,this._getFishBtn);
            if(this._isFishMove)
            {
               return;
            }
         }
         this._fishIconSp.addEventListener(MouseEvent.ROLL_OVER,onRollHandler);
         this._fishIconSp.addEventListener(MouseEvent.ROLL_OUT,onRollHandler);
         fishTemp = ItemManager.getInstance().getItemTemplate(String(orderData.fishId)) as Template_Fish;
      }
      
      public function get orderId() : int
      {
         return this._orderId;
      }
      
      public function set orderId(param1:int) : void
      {
         this._orderId = param1;
      }
      
      public function get fishId() : int
      {
         return this._fishId;
      }
      
      public function set fishId(param1:int) : void
      {
         this._fishId = param1;
      }
   }
}

