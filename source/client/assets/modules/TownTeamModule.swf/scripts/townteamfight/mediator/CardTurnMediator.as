package townteamfight.mediator
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.groupwar.GroupWarData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import townteamfight.proxy.TownTeamFightProxy;
   import townteamfight.utils.GL;
   import townteamfight.view.CardComp;
   import townteamfight.view.CardTurnComp;
   import townteamfight.view.UserCardsComp;
   import util.TextStyle;
   
   public class CardTurnMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "townteamfight.mediator.CardTurnMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _proxy:TownTeamFightProxy;
      
      public function CardTurnMediator(param1:CardTurnComp)
      {
         super(NAME,param1);
         param1.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         param1.addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         param1.addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this._proxy = facade.retrieveProxy(TownTeamFightProxy.NAME) as TownTeamFightProxy;
         this._proxy.dealCard();
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_INIT_DATA,NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_SHUFFLE,NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_UPDATA,NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_REWARD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_INIT_DATA:
               this.comp.initUserCardComps(this._proxy.cardTurnMembers,this._proxy.cardRewards,this._proxy.shuffleCardTurnRemainingTimes);
               this.comp.update(this._noteBody as Array);
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Chat,ModuleParams.act_Open));
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_SHUFFLE:
               this.comp.userCardComps[0].shuffleCardTurn(this._proxy.cardRewards);
               this.comp.userCardComps[0].btnStartCardTurnState(this._proxy.shuffleCardTurnRemainingTimes);
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_UPDATA:
               this.comp.update(this._noteBody as Array);
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_REWARD:
               this.comp.reward((this._noteBody as Array)[0],(this._noteBody as Array)[1],(this._noteBody as Array)[2]);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var btn:DisplayObject = null;
         var num:int = 0;
         var event:MouseEvent = param1;
         if(event.target is DisplayObject)
         {
            btn = event.target as DisplayObject;
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  switch(btn.name)
                  {
                     case CardTurnComp.BTN_EXIT:
                        sendNotification(NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_CLOSE);
                        break;
                     case UserCardsComp.BTN_SHUFFLE_CARD_TURN:
                        num = this._proxy.shuffleCardTurnGold[this._proxy.shuffleCardTurnGold.length - this._proxy.shuffleCardTurnRemainingTimes];
                        if(MainData.getInstance().userData.gold_num < num)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":GL.NO_SHUFFLE_ENOUGH_GOLD,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this._confirmSwitchPOP(function():void
                           {
                              comp.userCardComps[0].mouseChildren = false;
                              _proxy.shuffleDealCard(num);
                           },this.comp,UserCardsComp.BTN_SHUFFLE_CARD_TURN,StringUtil.substitute(GL.SHUFFLE_CARD_TURN_GOLD_TIP,num));
                        }
                        break;
                     case UserCardsComp.BTN_START_CARD_TURN:
                        (btn.parent as UserCardsComp).startCardTurn();
                        this.comp.switchTitle();
                        break;
                     case CardComp.BTN_DRAW:
                        this._proxy.selectedCardComp = btn.parent as CardComp;
                        if(this._proxy.cardTurnNum)
                        {
                           num = int(this._proxy.cardTurnGold[this._proxy.cardTurnNum - 1]);
                           if(MainData.getInstance().userData.gold_num < num)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.NO_ENOUGH_GOLD,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              this._confirmSwitchPOP(function():void
                              {
                                 _proxy.flopCardSelf(_proxy.selectedCardComp.uid,_proxy.selectedCardComp.index);
                              },this.comp,NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_UPDATA,StringUtil.substitute(GL.CARD_TURN_GOLD,num));
                           }
                        }
                        else
                        {
                           this._proxy.flopCardSelf(this._proxy.selectedCardComp.uid,this._proxy.selectedCardComp.index);
                        }
                        break;
                     case CardComp.BTN_RECEIVE:
                        this._proxy.selectedCardComp = btn.parent as CardComp;
                        PopUpCenter.confirmWin(GL.RECEIVE_TIP,function():void
                        {
                           _proxy.selectedCardComp.parent.mouseChildren = false;
                           _proxy.rewardCardSelf(_proxy.selectedCardComp.belly,_proxy.selectedCardComp.exp,_proxy.selectedCardComp.uid,_proxy.selectedCardComp.index);
                           comp.exitCopy.enabled = true;
                        },null,0,true);
                  }
                  break;
               case MouseEvent.MOUSE_OVER:
                  if(!(btn is Button) && btn.name == CardComp.BTN_DRAW)
                  {
                     (btn.parent as CardComp).drawBox.filters = [new GlowFilter(65514,1,8,8)];
                  }
                  break;
               case MouseEvent.MOUSE_OUT:
                  if(!(btn is Button) && btn.name == CardComp.BTN_DRAW)
                  {
                     (btn.parent as CardComp).drawBox.filters = [];
                  }
            }
         }
      }
      
      private function _confirmSwitchPOP(param1:Function, param2:Sprite, param3:String, param4:String, param5:int = 0) : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var callback:Function = param1;
         var par:Sprite = param2;
         var unique:String = param3;
         var content:String = param4;
         var node:int = param5;
         if(Boolean(node) && Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node)) || Boolean(GroupWarData.getNotConfirm(unique)))
         {
            callback();
         }
         else
         {
            pop = PopUpCenter.getWinByName(par.name + PopUpCenter.CONFIRM_SWITCH_SHOW_WINDOW + unique) as ConfirmSwitchShowWindow;
            if(Boolean(node) && Boolean(pop))
            {
               pop.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node);
            }
            pop = PopUpCenter.confirmSwitchShowWin(par,unique,content + TextStyle.CHAR_RETURN_WRAP,callback,null,0,true);
            if(node)
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               });
            }
            else
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  if(!pop.isAlertAgain)
                  {
                     GroupWarData.notConfirm[GroupWarData.notConfirm.length] = unique;
                  }
               });
               if(!pop.isAlertAgain)
               {
                  callback();
               }
            }
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      public function get comp() : CardTurnComp
      {
         return viewComponent as CardTurnComp;
      }
   }
}

