package allBlue.view.fish
{
   import allBlue.dataManager.AllBlueManager;
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.templates.Template_Fish;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CatchFishInfoUI extends UISprite
   {
      
      private var _catchCostLabel:Label;
      
      public var changeKrillBtn:Button;
      
      private var _krillIconBg:UISkin;
      
      private var _krillIcon:Icon;
      
      public var breedBtn:ImgButton;
      
      public var doubleBreedBtn:ImgButton;
      
      public function CatchFishInfoUI()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("fishInfoBg");
         _loc1_.y = 82;
         this.addChild(_loc1_);
         var _loc2_:Sprite = new Sprite();
         _loc2_.x = 435;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_16");
         _loc3_.setSize(150,24);
         _loc2_.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("allBlueFish.54"),TextFormatLib.format_0xffb932_12px_center);
         _loc4_.x = 18;
         _loc4_.y = 2;
         _loc2_.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("gold");
         _loc5_.x = 72;
         _loc5_.y = 5;
         _loc2_.addChild(_loc5_);
         this._catchCostLabel = new Label("",TextFormatLib.format_0xFFF600_12px);
         this._catchCostLabel.x = 92;
         this._catchCostLabel.y = 2;
         _loc2_.addChild(this._catchCostLabel);
         this.changeKrillBtn = new Button(Globalization.getString("allBlueFish.55"),null,77,UIManager.getMultiUISkin("button_big"));
         this.changeKrillBtn.x = 420;
         this.changeKrillBtn.y = 102;
         this.addChild(this.changeKrillBtn);
         var _loc6_:int = AllBlueManager.instance.getResetKrillGold();
         this.changeKrillBtn.setToolTip(StringUtil.substitute(Globalization.getString("allBlueFish.56"),_loc6_),UISprite.RIGHT_BOTTOM);
         this._krillIconBg = UIManager.getUISkin("fishBg");
         this._krillIconBg.setSize(50,50);
         this._krillIconBg.x = 180;
         this._krillIconBg.y = 93;
         this.addChild(this._krillIconBg);
         this._krillIcon = new Icon();
         this._krillIcon.x = 180;
         this._krillIcon.y = 93;
         this.addChild(this._krillIcon);
         this._krillIcon.buttonMode = true;
         this.breedBtn = new ImgButton(UIManager.getMultiUISkin("breedBtn"));
         this.breedBtn.x = 236;
         this.breedBtn.y = 95;
         this.addChild(this.breedBtn);
         this.breedBtn.setToolTip(Globalization.getString("allBlueFish.58"),UISprite.RIGHT_BOTTOM);
         this.doubleBreedBtn = new ImgButton(UIManager.getMultiUISkin("doubleBreedBtn"));
         this.doubleBreedBtn.x = 326;
         this.doubleBreedBtn.y = 95;
         this.addChild(this.doubleBreedBtn);
         var _loc7_:int = AllBlueManager.instance.getDoubleBreedCost();
         this.doubleBreedBtn.setToolTip(StringUtil.substitute(Globalization.getString("allBlueFish.98"),_loc7_),UISprite.RIGHT_BOTTOM);
      }
      
      public function updateCatchFishData(param1:int, param2:int, param3:int) : void
      {
         var fishUrl:String;
         var fishTemp:Template_Fish = null;
         var onRollHandler:Function = null;
         var catchCost:int = param1;
         var alreadyCatchTimes:int = param2;
         var krillId:int = param3;
         onRollHandler = function(param1:MouseEvent):void
         {
            var _loc2_:Point = null;
            switch(param1.type)
            {
               case MouseEvent.ROLL_OVER:
                  IconInfoMC.setContent(fishTemp);
                  _loc2_ = _krillIcon.localToGlobal(new Point(-180,0));
                  IconInfoMC.show(_loc2_,0);
                  break;
               case MouseEvent.ROLL_OUT:
                  IconInfoMC.hide();
            }
         };
         var vipLv:int = int(MainData.getInstance().userData.vip);
         var vipData:VIPData = VIPManager.instance.getVIPDataByVIP(vipLv);
         var freeTimes:int = int(vipData.catchFishFreeTimes);
         if(catchCost == 0)
         {
            freeTimes += 1;
         }
         if(freeTimes - alreadyCatchTimes > 0)
         {
            this._catchCostLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.73"),freeTimes - alreadyCatchTimes);
         }
         else
         {
            this._catchCostLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.59"),catchCost);
         }
         if(krillId == 0)
         {
            this._krillIcon.clear();
            this._krillIconBg.visible = true;
            return;
         }
         this._krillIconBg.visible = false;
         fishTemp = ItemManager.getInstance().getItemTemplate(String(krillId)) as Template_Fish;
         this._krillIcon.clear();
         fishUrl = AllBlueManager.instance.getFishIconUrl(krillId,1);
         this._krillIcon.setData(UrlManager.getAllBlueIMG(fishUrl));
         this._krillIcon.addEventListener(MouseEvent.ROLL_OVER,onRollHandler);
         this._krillIcon.addEventListener(MouseEvent.ROLL_OUT,onRollHandler);
      }
      
      public function getFishToBreed(param1:int) : void
      {
         var targetPoint:Point;
         var fishIcon:Icon = null;
         var fishId:int = param1;
         fishIcon = new Icon();
         fishIcon.setData(UrlManager.getAllBlueIMG("fishSmall" + fishId));
         fishIcon.x = Core.stgW / 2;
         fishIcon.y = Core.stgH / 2;
         Core.mainView.addChild(fishIcon);
         targetPoint = this._krillIcon.localToGlobal(new Point(0,0));
         TweenLite.to(fishIcon,1,{
            "x":targetPoint.x,
            "y":targetPoint.y,
            "scaleX":0.5,
            "scaleY":0.5,
            "visible":false,
            "onComplete":function():void
            {
               fishIcon.parent && fishIcon.parent.removeChild(fishIcon);
               fishIcon.dispose();
               fishIcon = null;
            }
         });
      }
   }
}

