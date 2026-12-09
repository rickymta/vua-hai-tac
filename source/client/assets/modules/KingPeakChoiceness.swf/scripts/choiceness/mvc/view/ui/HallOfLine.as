package choiceness.mvc.view.ui
{
   import choiceness.mvc.proxy.PeakFightState;
   import choiceness.mvc.proxy.ServiceChallengeProxy;
   import choiceness.mvc.proxy.UserFightInfo;
   import choiceness.mvc.view.donate.DonateWin;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class HallOfLine extends Line
   {
      
      protected var txt_value:Label;
      
      protected var txt_gift:Label;
      
      protected var bg:UISkin;
      
      protected var _contW:Number;
      
      protected var _contH:Number;
      
      protected var btn_gift:Button;
      
      protected var value_sp:UISprite;
      
      private var overBg:UISkin;
      
      protected var loseMC:UISkin;
      
      private var _data:UserFightInfo;
      
      private var hallofFame:HallOfFameOne;
      
      private var skin:UISkin;
      
      public function HallOfLine(param1:Number, param2:Number, param3:Number, param4:Number, param5:int, param6:String, param7:UISkin = null)
      {
         this._contH = param2;
         this._contW = param1;
         this.bg = param7 ? param7 : UIManager.getUISkin("group_bg");
         this.bg.setSize(285,200);
         this.value_sp = new UISprite();
         this.txt_value = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_value.autoSize = "center";
         this.txt_value.x = 6;
         this.txt_value.y = 4;
         this.txt_value.width = param1;
         this.txt_gift = new Label("0",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_gift.x = -48;
         this.txt_gift.y = 4;
         this.txt_gift.width = param1;
         super(param3,param4,param5,param6);
         this.skin = UIManager.getUISkin("tf_pop");
         this.addChild(this.skin);
         this.skin.x = 147;
         this.skin.y = 125;
         this.txt_value.visible = false;
         this.hallofFame = new HallOfFameOne();
         this.addChild(this.hallofFame);
         this.btn_gift = new Button("",null,24,UIManager.getMultiUISkin("btnThrowFlower"));
         this.btn_gift.x = 195;
         this.btn_gift.y = 122;
         addChild(this.btn_gift);
         this.txt_gift.x = this.btn_gift.x + this.btn_gift.width;
         this.txt_gift.y = 125;
         addChild(this.value_sp);
         this.value_sp.addChild(this.txt_value);
         this.value_sp.addChild(this.txt_gift);
         this.txt_gift.visible = this.btn_gift.visible = true;
         pane.addChild(this.bg);
         this.btn_gift.addEventListener(MouseEvent.CLICK,this.onBtnGiftHandler);
         this.btn_gift.x = 195;
         this.btn_gift.y = 122;
         addChild(this.btn_gift);
         line.x = 285;
         line.y = 160;
         this.updateState(param5);
      }
      
      protected function onBtnGiftHandler(param1:MouseEvent) : void
      {
         var _loc2_:ServiceChallengeProxy = null;
         var _loc3_:DonateWin = null;
         if(PeakFightState.getCurrState(MainData.getInstance().peakFightData.id) >= 8)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakFightRank.8"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            _loc2_ = AppFacade.instance.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
            if(_loc2_.isPopularSend())
            {
               if(PopUpCenter.containsWin(DonateWin.NAME))
               {
                  PopUpCenter.removePopUp(DonateWin.NAME);
               }
               _loc3_ = new DonateWin();
               PopUpCenter.addPopUp(DonateWin.NAME,_loc3_,false,true,this._data);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("peakFightRank.59"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
         }
      }
      
      protected function rollOutHandler(param1:MouseEvent) : void
      {
         this.overBg && this.overBg.parent && pane.removeChild(this.overBg);
      }
      
      protected function rollOverHandler(param1:MouseEvent) : void
      {
         if(Boolean(this.overBg) && Boolean(this.overBg.parent))
         {
            return;
         }
         this.overBg = this.overBg || UIManager.getUISkin("selected_general");
         this.overBg.setSize(this.bg.width + 2,this.bg.height + 2);
         --this.bg.x;
         --this.bg.y;
         pane.addChild(this.overBg);
      }
      
      public function playMC(param1:MovieClip) : void
      {
         var over:Function = null;
         var mc:MovieClip = param1;
         over = function():void
         {
            mc.addFrameScript(mc.totalFrames - 1,null);
            mc.stop();
            mc.parent && removeChild(mc);
         };
         if(pane.scaleX == -1)
         {
            mc.x = this.bg.x - this.bg.width / 2;
         }
         else
         {
            mc.x = this.bg.x + this.bg.width / 2;
         }
         mc.y = this.bg.y + this.bg.height / 2;
         addChild(mc);
         mc.addFrameScript(mc.totalFrames - 1,over);
      }
      
      public function addLoseMC() : void
      {
         this.loseMC = UIManager.getUISkin("lose");
         this.loseMC.x = pane.scaleX == -1 ? this.bg.x - this.loseMC.width : Number(this.bg.x);
         this.loseMC.y = -5;
         addChild(this.loseMC);
      }
      
      public function closeLoseMC() : void
      {
         this.loseMC && this.loseMC.parent && removeChild(this.loseMC);
      }
      
      protected function resizeX() : void
      {
         line.x = this.bg.x + this.bg.width - 4;
      }
      
      override public function addListener() : void
      {
         this.value_sp.addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         this.value_sp.addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      override public function get height() : Number
      {
         return this.bg.height;
      }
      
      override public function get width() : Number
      {
         return this.bg.x + this.bg.width + _lineW;
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this.txt_value.text = "";
         this.txt_value.textColor = 16759090;
         this.closeLoseMC();
      }
      
      override public function setData(param1:UserFightInfo) : void
      {
         this._data = param1;
         super.setData(param1);
         var _loc2_:int = int(Config.serverID.replace("game",""));
         this.txt_gift.visible = this.btn_gift.visible = param1.totalPopular != -1;
         this.txt_gift.text = param1.totalPopular.toString();
         this.btn_gift.visible = true;
         var _loc3_:String = "";
         _loc3_ = int(param1.fightForce[param1.final_rank]) == 0 ? param1.fightForce[param1.final_rank * 2] : param1.fightForce[param1.final_rank];
         _loc3_ = _loc3_ == null ? Globalization.getString("challenge.14") : _loc3_;
         this.hallofFame.setData(param1);
      }
      
      override public function updateState(param1:int) : void
      {
         super.updateState(param1);
         this.resizeX();
         switch(_direction)
         {
            case UP:
               line.y = 48;
               break;
            case DOWN:
               line.y = 160;
               break;
            default:
               throw new Error(_direction + "该开口方向不存在");
         }
      }
      
      override public function set scaleX(param1:Number) : void
      {
         pane.scaleX = param1;
         if(param1 == -1)
         {
            this.btn_gift.x = 195 - 285;
            this.txt_gift.x = this.btn_gift.x + this.btn_gift.width;
            this.hallofFame.x = -285;
            this.skin.x = -138;
         }
      }
      
      public function setCheerNum(param1:Object) : void
      {
         this.hallofFame.setCheerNum(0);
         if(param1)
         {
            this.hallofFame.setCheerNum(param1[0]);
         }
      }
      
      public function refreshPop(param1:int) : void
      {
         this.txt_gift.text = param1.toString();
      }
      
      public function get data() : UserFightInfo
      {
         return this._data;
      }
   }
}

