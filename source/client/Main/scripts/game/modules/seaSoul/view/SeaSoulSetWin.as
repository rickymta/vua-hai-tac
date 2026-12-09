package game.modules.seaSoul.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.CommonProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class SeaSoulSetWin extends PopUpWindow
   {
      
      public static const SET_KEY:String = "seaSoulLighten";
      
      public static const NAME:String = "game.modules.seaSoul.view.SeaSoulSetWin";
      
      private var _yesCheck:CheckBox;
      
      private var _btn:Button;
      
      public function SeaSoulSetWin()
      {
         super(300,140);
         this.isLive = false;
         this.title = Globalization.getString("seaSoul.35");
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.x = 6;
         _loc1_.setSize(280,90);
         pane.addChild(_loc1_);
         this._yesCheck = new CheckBox(Globalization.getString("seaSoul.36"),TextFormatLib.format_Verdana_0xFFB932_12px);
         this._yesCheck.x = 20;
         this._yesCheck.y = 20;
         pane.addChild(this._yesCheck);
         this._btn = new Button(Globalization.getString("preciouseInherit.17"),null,66);
         this._btn.x = 117;
         this._btn.y = 50;
         pane.addChild(this._btn);
         this._btn.addEventListener(MouseEvent.CLICK,this.onClick);
         var _loc2_:CommonProxy = AppFacade.instance.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         if(_loc2_.userConfigDic.hasOwnProperty(SET_KEY))
         {
            this._yesCheck.isCheck = _loc2_.userConfigDic[SET_KEY];
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:CommonProxy = AppFacade.instance.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         if(_loc2_.userConfigDic.hasOwnProperty(SET_KEY))
         {
            if(this._yesCheck.isCheck == _loc2_.userConfigDic[SET_KEY])
            {
               this.close();
               return;
            }
         }
         AppFacade.instance.sendNotification(NoticeConst.SAVE_USER_CONFIG,{
            "key":SET_KEY,
            "value":this._yesCheck.isCheck
         });
         this.close();
      }
   }
}

