package game.modules.pirateArena.view
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.manager.AssetManager;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.pirateArena.mediator.IntegralSettlementUIMediator;
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class IntegralSettlementUI extends PopUpWindow
   {
      
      public function IntegralSettlementUI()
      {
         super(1260,660,null,false);
         this.allowDrag = false;
         this.bg.bitmapData = AssetManager.getImgData("Bg");
         this.initUI();
         this.isLive = false;
         AppFacade.instance.registerMediator(new IntegralSettlementUIMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc1_:Bitmap = AssetManager.getImg("FightOver_title");
         _loc1_.x = (this.width - _loc1_.width) / 2;
         _loc1_.y = 30;
         this.addChild(_loc1_);
         var _loc2_:Bitmap = AssetManager.getImg("integralRank");
         _loc2_.x = _loc1_.x;
         _loc2_.y = _loc1_.y + 115;
         this.addChild(_loc2_);
         var _loc3_:Label = new Label(PirateArenaManager.myRankIntegralNum.toString(),TextFormatLib.format_0xFF0000_24px_s);
         _loc3_.x = _loc2_.x + _loc2_.width + 30;
         _loc3_.y = _loc2_.y + 10;
         this.addChild(_loc3_);
         var _loc4_:Bitmap = AssetManager.getImg("killNum");
         _loc4_.x = _loc1_.x;
         _loc4_.y = _loc2_.y + 55;
         this.addChild(_loc4_);
         var _loc5_:Label = new Label(PirateArenaManager.myKillNum.toString(),TextFormatLib.format_0x00FF00_24px_s);
         _loc5_.x = _loc4_.x + _loc4_.width + 30;
         _loc5_.y = _loc4_.y + 10;
         this.addChild(_loc5_);
         var _loc6_:Bitmap = AssetManager.getImg("getRY");
         _loc6_.x = _loc1_.x;
         _loc6_.y = _loc4_.y + 55;
         this.addChild(_loc6_);
         var _loc7_:Label = new Label(PirateArenaManager.overRyNum.toString(),TextFormatLib.format_0xFBFE01_24px_s);
         _loc7_.x = _loc6_.x + _loc6_.width + 30;
         _loc7_.y = _loc6_.y + 10;
         this.addChild(_loc7_);
         var _loc8_:Button = new Button(Globalization.getString("Gl.161"),null,85);
         _loc8_.height = 25;
         _loc8_.x = (this.width - _loc8_.width) / 2;
         _loc8_.y = this.height - 60;
         _loc8_.addEventListener(MouseEvent.CLICK,this.onClick);
         this.addChild(_loc8_);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification("BATTLE_REQUEST_QUIT");
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_INTEGRALSETTLEMENT,1));
         var _loc2_:PirateArenaProxy = AppFacade.instance.retrieveProxy(PirateArenaProxy.NAME) as PirateArenaProxy;
         _loc2_.escArenas();
         GameScene.closeScene(GameScene.PIRATE_ARENA_BATTLE);
         AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).close();
         AppFacade.instance.sendNotification(NoticeConst.CS_PIRATE_ARENA_STATE,false);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.updatePos();
      }
      
      override public function close() : void
      {
         AppFacade.instance.removeMediator(IntegralSettlementUIMediator.NAME);
         super.close();
      }
      
      public function updatePoint() : void
      {
         this.updatePos();
      }
      
      override protected function updatePos() : void
      {
         this.x = (Core.stg.stageWidth - this.width) / 2;
         this.y = (Core.stg.stageHeight - this.height) / 2;
      }
   }
}

