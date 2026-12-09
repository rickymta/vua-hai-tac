package challenge.mvc.mediator
{
   import challenge.mvc.view.SignUI;
   import challenge.mvc.view.utils.GL;
   import challenge.mvc.view.utils.TextStyle;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class SignUIMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "challenge.mvc.mediator.SignUIMediator";
      
      private const FULL:String = "full";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _challenge:Boolean;
      
      public function SignUIMediator(param1:SignUI)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this.signUI.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.signUI.addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.signUI.addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CS_CHALLENGE_ENTER,NoticeConst.CS_CHALLENGE_LEAVE,NoticeConst.SC_CHALLENGE_GETSIGNINFO,NoticeConst.SC_CHALLENGE_SIGNUP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         var _loc3_:int = 0;
         switch(this._noteName)
         {
            case NoticeConst.CS_CHALLENGE_ENTER:
               this._show();
               break;
            case NoticeConst.CS_CHALLENGE_LEAVE:
               this.signUI.kill();
               break;
            case NoticeConst.SC_CHALLENGE_GETSIGNINFO:
               this.signUI.freshenALLPlaceholder((this._noteBody as Array)[0],MainData.getInstance().userData.uid);
               break;
            case NoticeConst.SC_CHALLENGE_SIGNUP:
               if(Boolean(this._noteBody.type) && this._noteBody.type == this.FULL)
               {
                  this._confirmPOP(Globalization.getString(GL.CHALLENGE_POP),NoticeConst.CS_CHALLENGE_CHALLENGE,this._noteBody.groupID,this._noteBody.index);
               }
               else
               {
                  _loc2_ = int(MainData.getInstance().userData.uid);
                  if(this._noteBody.index.groupID != 4)
                  {
                     _loc3_ = 1;
                  }
                  this.signUI.freshenPlaceholder(_loc3_,this._noteBody.index.index,this._noteBody.winer.uid,_loc2_,this._noteBody.loser);
                  if(this._challenge && (Boolean(this._noteBody.winer.uid == _loc2_) || Boolean(this._noteBody.loser && this._noteBody.loser.uid == _loc2_)))
                  {
                     sendNotification(NoticeConst.CHALLENGE_COMP_CD_PLAYBACK,this._noteBody.replay);
                     this._challenge = false;
                  }
               }
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:Point = null;
         if(param1.target is Sprite && (param1.target as Sprite).buttonMode)
         {
            _loc2_ = param1.target as Sprite;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  _loc5_ = _loc2_.parent.localToGlobal(new Point(0,0));
                  _loc5_.y += 50;
                  if(this.signUI.userInfo.parent)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString(GL.SIGNED),
                        "textFormat":TextFormatLib.format_0x00FF00_14px,
                        "point":_loc5_
                     });
                  }
                  else
                  {
                     _loc4_ = _loc2_.name.split(TextStyle.CHAR_UNDERLINE);
                     _loc3_ = this._getGroupID(_loc4_[1]);
                     if(_loc4_[0] == this.signUI.BTN_CHALLENGE)
                     {
                        if((facade.retrieveMediator(ScenceUIMediator.NAME) as ScenceUIMediator).scenceUI.cdTime[1])
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.CD_ING),
                              "textFormat":TextFormatLib.format_0x00FF00_14px,
                              "point":_loc5_
                           });
                        }
                        else
                        {
                           this._confirmPOP(Globalization.getString(GL.CHALLENGE_POP),NoticeConst.CS_CHALLENGE_CHALLENGE,_loc3_,_loc4_[2],NoticeConst.CS_CHALLENGE_CHALLENGE);
                        }
                     }
                     else if(_loc4_[0] == this.signUI.BTN_SIGN_UP)
                     {
                        this._confirmPOP(Globalization.getString(GL.SIGN_POP),NoticeConst.CS_CHALLENGE_SIGNUP,_loc3_,_loc4_[2],NoticeConst.CS_CHALLENGE_SIGNUP);
                     }
                  }
                  break;
               case MouseEvent.MOUSE_OVER:
                  this.signUI.setBTNGlow(_loc2_ as Sprite);
                  break;
               case MouseEvent.MOUSE_OUT:
                  this.signUI.removeBTNGlow();
            }
         }
      }
      
      private function _confirmPOP(param1:String, param2:String, param3:int, param4:int, param5:String = "") : void
      {
         var _confirmCallback:Function = null;
         var popTXT:String = param1;
         var note:String = param2;
         var id:int = param3;
         var place:int = param4;
         var onlyName:String = param5;
         _confirmCallback = function():void
         {
            sendNotification(note,{
               "groupID":id,
               "index":place
            });
            if(note == NoticeConst.CS_CHALLENGE_CHALLENGE)
            {
               _challenge = true;
            }
         };
         var par:UISprite = facade.retrieveMediator(ChallengeMediator.NAME).getViewComponent() as UISprite;
         var pop:ConfirmSwitchShowWindow = PopUpCenter.confirmSwitchShowWin(par,"",popTXT + TextStyle.CHAR_RETURN_WRAP,_confirmCallback,null,0,true);
         if(!pop.isAlertAgain)
         {
            _confirmCallback();
         }
      }
      
      private function _getGroupID(param1:int) : int
      {
         var _loc2_:int = 0;
         if(param1)
         {
            _loc2_ = int(MainData.getInstance().userData.group_id);
         }
         else
         {
            _loc2_ = 4;
         }
         return _loc2_;
      }
      
      private function _show() : void
      {
         this.signUI.setGroupIcon(MainData.getInstance().userData.group_id);
         if(this.signUI.userInfo.numChildren)
         {
            this.signUI.setIconName(MainData.getInstance().userData.uname);
         }
      }
      
      public function get signUI() : SignUI
      {
         return viewComponent as SignUI;
      }
   }
}

