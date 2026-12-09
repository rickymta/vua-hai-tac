package servicechallengeworship.compent
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class ServiceChallengeWorshipUserIcon extends UISprite
   {
      
      private static const htids:Array = [11003,11002,11006,11004,11001,11005];
      
      private static const personCoor:Array = [-110,-45,-25,-65,-40,-100];
      
      private var body:Sprite;
      
      private var title1:Sprite;
      
      private var title2:Sprite;
      
      private var title3:Sprite;
      
      private var bg:UISkin;
      
      private var comment1:Label;
      
      private var comment2:Label;
      
      private const bottomY:int = 500;
      
      private const titles:Array = [];
      
      private var nameUic1:Label;
      
      private var nameUic2:Label;
      
      public function ServiceChallengeWorshipUserIcon()
      {
         var _loc1_:DisplayObject = null;
         super();
         this.body = addChild(new Sprite()) as Sprite;
         this.title1 = addChild(new Sprite()) as Sprite;
         this.title2 = addChild(new Sprite()) as Sprite;
         this.title3 = addChild(new Sprite()) as Sprite;
         this.title1.x = 55;
         this.title1.y = 195;
         this.title2.x = 59;
         this.title2.y = 196;
         this.title3.x = 41;
         this.title3.y = 195;
         _loc1_ = this.title1.addChild(UIManager.getUISkin("ServiceChallengeIcon1"));
         _loc1_ = this.title2.addChild(UIManager.getUISkin("ServiceChallengeIcon1"));
         _loc1_ = this.title3.addChild(UIManager.getUISkin("ServiceChallengeIcon1"));
         _loc1_ = this.title1.addChild(UIManager.getUISkin("ServiceChallengeIcon2"));
         _loc1_.x = 26;
         _loc1_.y = -46;
         _loc1_ = this.title2.addChild(UIManager.getUISkin("ServiceChallengeIcon8"));
         _loc1_.x = 26;
         _loc1_.y = -46;
         _loc1_ = this.title3.addChild(UIManager.getUISkin("ServiceChallengeIcon7"));
         _loc1_.x = 26;
         _loc1_.y = -46;
         _loc1_ = this.title1.addChild(UIManager.getUISkin("ServiceChallengeWorshipChampionIcon"));
         _loc1_.x = 17;
         _loc1_.y = 6;
         _loc1_ = this.title2.addChild(UIManager.getUISkin("ServiceChallengeWorshipRunnerUpIcon"));
         _loc1_.x = 17;
         _loc1_.y = 10;
         _loc1_ = this.title3.addChild(UIManager.getUISkin("ServiceChallengeWorshipThirdIcon1"));
         _loc1_.x = 8;
         _loc1_.y = 10;
         this.title1.visible = this.title2.visible = this.title3.visible = false;
         this.titles.push(this.title1,this.title2,this.title3);
         this.bg = addChild(UIManager.getUISkin("ServiceChallengeIcon3")) as UISkin;
         this.bg.x = 5;
         this.bg.y = 477;
         this.comment1 = addChild(new Label(Globalization.getString("servicechallengeworship.31"),TextFormatLib.format_0xFFED89_12px_s)) as Label;
         this.comment1.x = 35;
         this.comment1.y = 476;
         this.comment2 = addChild(new Label("",TextFormatLib.format_0xFFB932_12px_songti)) as Label;
         this.comment2.x = 38;
         this.comment2.y = 507;
         this.comment2.width = 150;
         this.comment2.wordWrap = true;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.SERVICE_CHALLENGE_WORSHIP_COMMENT);
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      public function setData(param1:int, param2:String, param3:String, param4:int, param5:int, param6:String, param7:String) : void
      {
         while(this.body.numChildren != 0)
         {
            this.body.removeChildAt(0);
         }
         var _loc8_:int = htids.indexOf(param4);
         this.body.x = this.titles[param5].x + personCoor[_loc8_];
         this.nameUic1 && this.nameUic1.parent && this.nameUic1.parent.removeChild(this.nameUic1);
         this.nameUic2 && this.nameUic2.parent && this.nameUic2.parent.removeChild(this.nameUic2);
         this.nameUic1 = addChild(new Label("",TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this.nameUic2 = addChild(new Label("",TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         switch(param5)
         {
            case 0:
               this.nameUic1.x = this.nameUic2.x = 87;
               this.nameUic1.y = 225;
               break;
            case 1:
               this.nameUic1.x = this.nameUic2.x = 92;
               this.nameUic1.y = 230;
               break;
            case 2:
               this.nameUic1.x = this.nameUic2.x = 76;
               this.nameUic1.y = 226;
         }
         this.nameUic2.y = this.nameUic1.y + 18;
         this.nameUic1.autoSize = TextFieldAutoSize.CENTER;
         this.nameUic1.width = 70;
         this.nameUic1.text = param2;
         this.nameUic2.autoSize = TextFieldAutoSize.CENTER;
         this.nameUic2.width = 70;
         this.nameUic2.text = param3;
         var _loc9_:int = _loc8_ + 1;
         var _loc10_:String = param5 == 0 ? "ServiceChallengeWorshipChampion" : "ServiceChallengeWorshipRunnerUp";
         _loc10_ = "ServiceChallengeWorshipRunnerUp";
         var _loc11_:UISkin = UIManager.getUISkin(_loc10_ + _loc9_);
         this.body.addChild(_loc11_);
         this.body.y = this.bottomY - _loc11_.bitmapData.height;
         this.titles[param5].visible = true;
         this.setComment(param6,param7);
      }
      
      public function setComment(param1:String, param2:String) : void
      {
         this.comment2.text = param1 == "" ? param2 : param1;
      }
      
      private function finedHeroIndex(param1:int) : int
      {
         var _loc3_:XML = null;
         var _loc2_:int = 0;
         for each(_loc3_ in XmlManager.heroTemplete.heroes)
         {
            if(int(_loc3_.@htid) == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return 0;
      }
   }
}

