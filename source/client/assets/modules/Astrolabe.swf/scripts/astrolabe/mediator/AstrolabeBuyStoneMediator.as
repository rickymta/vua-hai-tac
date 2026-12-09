package astrolabe.mediator
{
   import astrolabe.view.AstrolabeBuyStone;
   import astrolabe.view.utils.GL;
   import astrolabe.view.utils.TextStyle;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class AstrolabeBuyStoneMediator extends PirateMediator
   {
      
      public static const NAME:String = "astrolabe.mediator.AstrolabeBuyStoneMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _bellyCost:int;
      
      private var _bellyStone:int;
      
      private var _goldCost:int;
      
      private var _goldStone:int;
      
      private var _advCost:int;
      
      private var _advStone:int;
      
      private var _platinumCost:int;
      
      private var _platinumStone:int;
      
      public function AstrolabeBuyStoneMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override public function onRegister() : void
      {
         this._bellyCost = int(XmlManager.starstone.starstone.@bellyCost);
         this._bellyStone = int(XmlManager.starstone.starstone.@bellyStone);
         this._goldCost = int(XmlManager.starstone.starstone.@goldCost);
         this._goldStone = int(XmlManager.starstone.starstone.@goldStone);
         this._advCost = int(XmlManager.starstone.starstone.@advCost);
         this._advStone = int(XmlManager.starstone.starstone.@advStone);
         this._platinumCost = int(XmlManager.starstone.starstone.@platinumCost);
         this._platinumStone = int(XmlManager.starstone.starstone.@platinumStone);
         this.comp.setBuyNum([[this._bellyStone,this._bellyCost],[this._goldStone,this._goldCost],[this._advStone,this._advCost],[this._platinumStone,this._platinumCost]]);
         this.comp.setBuyTip(0,this._bellyCost,this._bellyStone,MainData.getInstance().astrolabeData.bellyCount);
         this.comp.setBuyTip(1,this._goldCost,this._goldStone,MainData.getInstance().astrolabeData.goldCount);
         this.comp.setBuyTip(2,this._advCost,this._advStone);
         this.comp.setBuyTip(3,this._platinumCost,this._platinumStone);
         this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ASTROLABE_BUY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.SC_ASTROLABE_BUY:
               switch(this._noteBody)
               {
                  case 0:
                     this.comp.setStoneNum(MainData.getInstance().astrolabeData.stone,this._bellyStone);
                     this.comp.setBuyTip(0,this._bellyCost,this._bellyStone,MainData.getInstance().astrolabeData.bellyCount);
                     break;
                  case 3:
                     this.comp.setStoneNum(MainData.getInstance().astrolabeData.stone,this._advStone);
                     this.comp.setBuyTip(2,this._advCost,this._advStone);
                     break;
                  case 4:
                     this.comp.setStoneNum(MainData.getInstance().astrolabeData.stone,this._platinumStone);
                     this.comp.setBuyTip(3,this._platinumCost,this._platinumStone);
                     break;
                  default:
                     this.comp.setStoneNum(MainData.getInstance().astrolabeData.stone,this._goldStone);
                     this.comp.setBuyTip(1,this._goldCost,this._goldStone,MainData.getInstance().astrolabeData.goldCount);
               }
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = null;
         if(param1.target is Button)
         {
            _loc2_ = param1.target as Button;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc2_.name)
                  {
                     case AstrolabeBuyStone.BELLY_BTN:
                        if(MainData.getInstance().userData.belly_num < this._bellyCost)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.BELLY_NO),
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           sendNotification(NoticeConst.CS_ASTROLABE_BUY,0);
                        }
                        break;
                     case AstrolabeBuyStone.GOLD_BTN:
                        if(MainData.getInstance().astrolabeData.goldCount)
                        {
                           sendNotification(NoticeConst.CS_ASTROLABE_BUY,2);
                        }
                        else if(MainData.getInstance().userData.gold_num < this._goldCost)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.GOLD_NO),
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this._confirmPOP(StringUtil.substitute(Globalization.getString(GL.BUY_STONE_TIP_D),this._goldCost,this._goldStone),NoticeConst.CS_ASTROLABE_BUY,1,NAME + "1");
                        }
                        break;
                     case AstrolabeBuyStone.ADVANCE_BTN:
                        if(MainData.getInstance().userData.gold_num < this._advCost)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.GOLD_NO),
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this._confirmPOP(StringUtil.substitute(Globalization.getString(GL.BUY_STONE_TIP_D),this._advCost,this._advStone),NoticeConst.CS_ASTROLABE_BUY,3,NAME + "3");
                        }
                        break;
                     case AstrolabeBuyStone.PLATINUM_BTN:
                        if(MainData.getInstance().userData.gold_num < this._platinumCost)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.GOLD_NO),
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this._confirmPOP(StringUtil.substitute(Globalization.getString(GL.BUY_STONE_TIP_D),this._platinumCost,this._platinumStone),NoticeConst.CS_ASTROLABE_BUY,4,NAME + "4");
                        }
                  }
            }
         }
      }
      
      private function _confirmPOP(param1:String, param2:String, param3:Object = null, param4:String = "") : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var _check:Function = null;
         var _confirmCallback:Function = null;
         var popTXT:String = param1;
         var note:String = param2;
         var body:Object = param3;
         var onlyName:String = param4;
         _check = function():void
         {
            dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.Node_ASTROLABE_TONE,(pop.cbAlertAgain as SwitchButton).isCheck);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
         };
         _confirmCallback = function():void
         {
            sendNotification(note,body);
         };
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_ASTROLABE_TONE))
         {
            _confirmCallback();
         }
         else
         {
            pop = PopUpCenter.confirmSwitchShowWin(this.comp,onlyName,popTXT + TextStyle.CHAR_RETURN_WRAP,_confirmCallback,null,0,true);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.Node_ASTROLABE_TONE,(pop.cbAlertAgain as SwitchButton).isCheck);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
         }
      }
      
      public function get comp() : AstrolabeBuyStone
      {
         return viewComponent as AstrolabeBuyStone;
      }
   }
}

