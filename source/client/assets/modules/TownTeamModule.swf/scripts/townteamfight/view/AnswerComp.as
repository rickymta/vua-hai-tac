package townteamfight.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import townteamfight.proxy.TownTeamFightProxy;
   import townteamfight.utils.GL;
   import townteamfight.utils.Texture;
   
   public class AnswerComp extends PopUpWindow
   {
      
      public static const NAME:String = "townteamfight.view.AnswerComp";
      
      public static const BTN_CONFIRM:String = "btnConfirmAnswerComp";
      
      public static const BTN_RADIO:String = "btnRadioAnswerComp";
      
      private var _selected:int = 1;
      
      public function AnswerComp(param1:String, param2:String, param3:Vector.<String>)
      {
         var _loc9_:RadioButton = null;
         super(100,100,UIManager.getUISkin(Texture.WIN_GUIDE));
         closeBtnVisible = false;
         title = GL.TREASURE_ANSWER_TITLE;
         isLive = false;
         var _loc4_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc4_.x = 6;
         _loc4_.y = 30;
         var _loc5_:Number = 400;
         var _loc6_:Label = addChild(new Label(param1,TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc6_.x = 18;
         _loc6_.y = 40;
         _loc6_.wordWrap = true;
         _loc6_.width = _loc5_;
         var _loc7_:Label = addChild(new Label(param2,TextFormatLib.format_0x00FF00_12px)) as Label;
         _loc7_.x = 18;
         _loc7_.y = _loc6_.y + _loc6_.height + 6;
         _loc7_.wordWrap = true;
         _loc7_.width = _loc5_;
         var _loc8_:UISkin = addChild(UIManager.getUISkin(Texture.LINE_2)) as UISkin;
         _loc8_.x = 14;
         _loc8_.y = _loc7_.y + _loc7_.height + 4;
         _loc8_.setSize(_loc5_,2);
         var _loc10_:int = int(param3.length);
         var _loc11_:UISprite = addChild(new UISprite()) as UISprite;
         _loc11_.x = 18;
         _loc11_.y = _loc8_.y + _loc8_.height + 10;
         var _loc12_:int = 0;
         while(_loc12_ < _loc10_)
         {
            _loc9_ = _loc11_.addChild(new RadioButton(param3[_loc12_],TextFormatLib.format_0xFFB932_12px,NAME + BTN_RADIO,false,null,true)) as RadioButton;
            _loc9_.name = BTN_RADIO + (_loc12_ + 1);
            if(_loc12_ == 0)
            {
               _loc9_.isCheck = true;
            }
            _loc9_.y = 30 * _loc12_;
            _loc12_++;
         }
         _loc4_.setSize(416,_loc11_.y + _loc11_.height - 10);
         var _loc13_:Button = addChild(new Button(GL.CONFIRM,null,80,UIManager.getMultiUISkin(Texture.BTN_NORMAL))) as Button;
         _loc13_.x = 190;
         _loc13_.y = _loc4_.y + _loc4_.height + 5;
         _loc13_.name = BTN_CONFIRM;
         setSize(428,_loc13_.y + _loc13_.height + 10);
         addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = null;
         if(param1.target is ButtonModel)
         {
            _loc2_ = param1.target as ButtonModel;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  if(_loc2_ is RadioButton)
                  {
                     this._selected = int(_loc2_.name.replace(BTN_RADIO,""));
                  }
                  else
                  {
                     if(_loc2_.name == BTN_CONFIRM)
                     {
                        (AppFacade.instance.retrieveProxy(TownTeamFightProxy.NAME) as TownTeamFightProxy).onQuestion(this._selected);
                     }
                     close();
                  }
            }
         }
      }
   }
}

