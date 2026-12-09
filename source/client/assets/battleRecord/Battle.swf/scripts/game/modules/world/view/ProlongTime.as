package game.modules.world.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.groupwar.GroupWarData;
   import game.manager.UIManager;
   import game.modules.elves.manager.ElvesManager;
   import game.modules.world.proxys.WorldProxy;
   import game.modules.world.utils.WordMapUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.TextStyle;
   
   public class ProlongTime extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.world.view.ProlongTime";
      
      public static const BTN_CONFIRM:String = "BTN_CONFIRM";
      
      public static const BTN_RADIO:String = "BTN_RADIO";
      
      private var _config:Vector.<Vector.<String>> = (AppFacade.instance.retrieveProxy(WorldProxy.NAME) as WorldProxy).prolongConfig;
      
      private var _configLen:int = this._config.length;
      
      private var _offsetH:Number = this._configLen * 35;
      
      private var _selected:int = 1;
      
      private var _port_id:int;
      
      private var _page_id:int;
      
      private var _resource_id:int;
      
      private var _occupyTime:Number;
      
      public function ProlongTime(param1:int, param2:int, param3:int, param4:Number)
      {
         this._port_id = param1;
         this._page_id = param2;
         this._resource_id = param3;
         this._occupyTime = param4;
         super(330,140 + this._offsetH);
         isLive = false;
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initStage(param1:Event = null) : void
      {
         var _loc4_:UISkin = null;
         var _loc5_:UISkin = null;
         var _loc6_:RadioButton = null;
         var _loc7_:String = null;
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         var _loc2_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc2_.x = 8;
         _loc2_.y = 30;
         _loc2_.setSize(315,60 + this._offsetH);
         var _loc3_:Label = addChild(new Label(Globalization.getString("world.6"),TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc3_.y = 45;
         _loc3_.width = 330;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc4_ = addChild(UIManager.getUISkin("split_line")) as UISkin;
         _loc4_.x = 20;
         _loc4_.y = 70;
         _loc4_.setSize(290,2);
         var _loc8_:int = 0;
         while(_loc8_ < this._configLen)
         {
            if(ElvesManager.getInstance().isOpenOrd())
            {
               _loc7_ = "0";
            }
            else
            {
               _loc7_ = this._config[_loc8_][1];
            }
            _loc6_ = addChild(new RadioButton(StringUtil.substitute(Globalization.getString("world.7"),this._config[_loc8_][3],_loc7_,this._config[_loc8_][2]),TextFormatLib.format_0xFFB932_12px,NAME + BTN_RADIO,false,null,true)) as RadioButton;
            _loc6_.name = BTN_RADIO + (_loc8_ + 1);
            if(_loc8_ == 0)
            {
               _loc6_.isCheck = true;
            }
            _loc6_.x = 30;
            _loc6_.y = 80 + 35 * _loc8_;
            if(int(this._config[_loc8_][4]))
            {
               _loc5_ = addChild(UIManager.getUISkin("v" + int(this._config[_loc8_][4]))) as UISkin;
               _loc5_.x = _loc6_.x + _loc6_.width;
               _loc5_.y = _loc6_.y;
               if(MainData.getInstance().userData.vip < int(this._config[_loc8_][4]))
               {
                  _loc6_.mouseChildren = false;
                  _loc6_.mouseEnabled = false;
               }
            }
            _loc4_ = addChild(UIManager.getUISkin("split_line")) as UISkin;
            _loc4_.x = 20;
            _loc4_.y = _loc6_.y + _loc6_.height + 2;
            _loc4_.setSize(290,2);
            _loc8_++;
         }
         var _loc9_:Button = addChild(new Button(Globalization.getString("Globalization.37"),null,64,UIManager.getMultiUISkin("button_big"))) as Button;
         _loc9_.x = 85;
         _loc9_.name = BTN_CONFIRM;
         var _loc10_:Button = addChild(new Button(Globalization.getString("Globalization.38"),null,64,UIManager.getMultiUISkin("button_big"))) as Button;
         _loc10_.x = 165;
         _loc9_.y = _loc10_.y = height - 42;
         addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var gold:Number = NaN;
         var execution:int = 0;
         var time:int = 0;
         var btn:Sprite = null;
         var event:MouseEvent = param1;
         if(event.target is ButtonModel)
         {
            btn = event.target as ButtonModel;
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  if(btn is RadioButton)
                  {
                     this._selected = int(btn.name.replace(BTN_RADIO,""));
                  }
                  else
                  {
                     if(btn.name == BTN_CONFIRM)
                     {
                        if(WordMapUtil.isCanOpenGold(this._occupyTime))
                        {
                           if(ElvesManager.getInstance().isOpenOrd())
                           {
                              gold = 0;
                           }
                           else
                           {
                              gold = Number(this._config[this._selected - 1][1]);
                           }
                           execution = int(this._config[this._selected - 1][2]);
                           if(MainData.getInstance().userData.gold_num < gold)
                           {
                              AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":Globalization.getString("world.3"),
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(MainData.getInstance().userData.cur_execution < execution)
                           {
                              AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":Globalization.getString("world.4"),
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              time = int(this._config[this._selected - 1][3]);
                              if(gold)
                              {
                                 this._confirmSwitchPOP(function():void
                                 {
                                    (AppFacade.instance.retrieveProxy(WorldProxy.NAME) as WorldProxy).getExtendResourceTimeByGold(_port_id,_page_id,_resource_id,_selected,gold,execution,time);
                                 },this,NAME,StringUtil.substitute(Globalization.getString("world.7"),time,gold,execution),CloseNoticeFuncNode.NODE_WORLD_PROLONG_TIME);
                              }
                              else
                              {
                                 (AppFacade.instance.retrieveProxy(WorldProxy.NAME) as WorldProxy).getExtendResourceTimeByGold(this._port_id,this._page_id,this._resource_id,this._selected,gold,execution,time);
                              }
                           }
                        }
                        else
                        {
                           AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":StringUtil.substitute(Globalization.getString("world.2"),WordMapUtil.getCanOpenGoldTime()),
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                     }
                     close();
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
         if(Boolean(node) && Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node)) || GroupWarData.getNotConfirm(unique))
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
                  AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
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
   }
}

